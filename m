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
Message-ID: <20261213213709.uy2mhLtqo-l9oBzO61YUNkgA6Dpgv2EC0rh-AEKIFKQ@z>

Disclosure: I used an AI assistant to help draft this; every version, path and claim below was verified by building and running it on my hardware.

`hailo_platform` (pyhailort) is what the detector imports and it is not in this PR. I packaged it on top of `hailort_4` from here and it works with Frigate 0.17.2.

Facts that cost me time, in case they help whoever writes it:

- pybind11 must be 2.13.6, which is upstream's pin; 3.0.4 does not compile against these bindings.
- `future` has to go from `install_requires` on 3.13.
- It needs `hailort_4`'s `src` and patch set, not only the built library, because the binding translation units include headers from the source tree.
- `setup.py` drives cmake itself: `dontUseCmakeConfigure = true`, and `HAILORT_INCLUDE_DIR`, `LIBHAILORT_PATH`, `PYTHON_EXECUTABLE` are forwarded as cmake variables.
- Built artifact is `_pyhailort.cpython-313-x86_64-linux-gnu.so`.
- Without the udev mode rule on `/dev/hailo0` the detector cannot open the device.

Verified on a Hailo-8L (`1e60:2864`): `hailortcli fw-control identify` reports HAILO8L and the detector runs across 4 cameras.
