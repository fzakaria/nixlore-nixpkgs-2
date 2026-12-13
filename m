From: "lepinx" <lepinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] frigate: add hailo8l support
Date: Sun, 13 Dec 2026 21:37:09 +0000
Message-ID: <591153.c7680840009@nixpkgs.nixlore.dev>
In-Reply-To: <591153@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153#issuecomment-7680840009
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hi, thanks for this — I'm running the `hailort_4` packaging from this PR on a Hailo-8L and
it works end to end with Frigate 0.17.2's `hailo8l` detector.

To close the gap I packaged the **Python bindings** (`pyhailort`, i.e. `hailo_platform` +
the `_pyhailort` extension). The detector does `from hailo_platform import HEF,
FormatType, HailoSchedulingAlgorithm, VDevice`, and `hailortcli` (already provided by
`hailort_4`) covers the `fw-control identify` architecture probe — so with this the
detector needs nothing local.

Verified in that setup:

- `_pyhailort.cpython-313-x86_64-linux-gnu.so` built against `hailort_4`'s
  `libhailort.so`, `pythonImportsCheck = [ "hailo_platform" ]` passes.
- `hailortcli fw-control identify` reports `Device Architecture: HAILO8L`.
- Frigate 0.17.2 runs the detector at ~13 inferences/s per camera with 4 cameras.

Three things that bit me and are worth carrying into the package:

**1. pybind11 must be 2.13.6, not nixpkgs' current 3.x.** Upstream's
`cmake/external/pybind11.cmake` pins 2.13.6. With 3.0.4 the binding sources do not compile
(fails with an inconsistent lambda return-type deduction); using the release upstream pins
fixes it, and I replace the FetchContent declaration with a `fetchFromGitHub` so the build
stays reproducible and offline.

**2. `future` has to be dropped from `install_requires`.** `setup.py` declares it, but it is
disabled in nixpkgs for 3.13+, and `hailo_platform` only uses it via `from builtins import
...`, which is native in py3. A `sed -i '/"future",/d' setup.py` in `postPatch` is enough.

**3. The package needs `hailort_4`'s `src` *and* its patch set, not just the built library.**
The binding translation units include HailoRT headers straight from the source tree
(`HAILORT_COMMON_DIR`), so the C++20/fmt/system-deps patches must be applied here too or
the headers and the built `libhailort.so` disagree. Concretely:
`inherit (hailort_4) src patches;` plus `buildInputs = [ hailort_4 spdlog fmt ]` and
`env = { HAILORT_INCLUDE_DIR = "${hailort_4}/include"; LIBHAILORT_PATH =
"${hailort_4}/lib/libhailort.so"; PYTHON_EXECUTABLE = "${python.interpreter}"; }`
(`setup.py`'s `build_ext` forwards those as CMake variables), with
`dontUseCmakeConfigure = true` since `setup.py` drives cmake itself.
`dependencies = [ argcomplete contextlib2 netaddr netifaces numpy ]`.

Two integration notes for the Frigate side of this PR, both of which produce confusing
symptoms rather than clean errors:

- **udev mode rule.** The driver creates `/dev/hailo0` as `root:root 0600`. If the Frigate
  unit does not run as root, every `VDevice.create` fails with
  `HAILO_OUT_OF_PHYSICAL_DEVICES` (or `EACCES` from `hailortcli`). Upstream ships
  `51-hailo-udev.rules` with `SUBSYSTEM=="hailo_chardev", MODE="0666"`; the module support
  probably wants to install it (or a group-based equivalent) when the detector is enabled.
- **Kernel range.** `hailort-drivers` 4.24.0 **oopses on Linux 6.18** in
  `hailo_vdma_buffer_map()` (NULL mm in the mmap-lock path), and the faulting task dies
  holding the device mutex, so the device then wedges until reboot: the detector process
  starts, reports healthy, and silently stops feeding the pipeline. It works on 6.12 LTS.
  I'm raising it with Hailo (their GitHub repos have issues disabled); meanwhile it is
  probably worth a note (or a kernel assertion) in the module documentation, because a user
  on a 6.18 kernel will see "detector running" with no detections and no obvious error.

I'm happy to open a PR with the `pyhailort` derivation, either standalone or folded into
this one if you prefer to keep the runtime and the bindings coupled — I'd lean towards
coupling them, since the bindings must match `hailort_4.version` exactly (they link
`libhailort` and include its headers). If you'd rather I drop the derivation here first so
you can see the whole shape, say the word and I'll paste it.
