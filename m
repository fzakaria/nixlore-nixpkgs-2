From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure of img2pdf as a dependency of pdfarranger
Date: Thu, 15 Sep 2022 17:13:16 +0000
Message-ID: <191359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191359
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build img2pdf

### Build log
```Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/l86m98qbbn0ivf53scy824131d5x54p2-img2pdf-0.4.4.tar.gz
source root is img2pdf-0.4.4
setting SOURCE_DATE_EPOCH to timestamp 1649364489 of file img2pdf-0.4.4/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
copying src/img2pdf.py -> build/lib
copying src/jp2.py -> build/lib
running egg_info
writing src/img2pdf.egg-info/PKG-INFO
writing dependency_links to src/img2pdf.egg-info/dependency_links.txt
writing entry points to src/img2pdf.egg-info/entry_points.txt
writing requirements to src/img2pdf.egg-info/requires.txt
writing top-level names to src/img2pdf.egg-info/top_level.txt
reading manifest file 'src/img2pdf.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'test.sh'
warning: no files found matching 'magick.py'
adding license file 'LICENSE'
```
### Additional context
img2pdf was built as a dependency of pdfarranger with a flake. However, I can install img2pdf and pdfarranger with `nix-env -iA nixos.img2pdf`.
This log directly from `nixos-rebuild`:
```
error: builder for '/nix/store/0cd6ni90qsmkn37399487lwnkvqlv0jr-python3.10-img2pdf-0.4.4.drv' failed with exit code 1;
       last 10 log lines:
       > =========================== short test summary info ============================
       > FAILED src/img2pdf_test.py::test_jpg_cmyk[internal] - ValueError: could not c...
       > FAILED src/img2pdf_test.py::test_jpg_cmyk[pikepdf] - ValueError: could not co...
       > FAILED src/img2pdf_test.py::test_png_rgb16[internal] - ValueError: could not ...
       > FAILED src/img2pdf_test.py::test_png_rgb16[pikepdf] - ValueError: could not c...
       > FAILED src/img2pdf_test.py::test_png_gray16[internal] - ValueError: could not...
       > FAILED src/img2pdf_test.py::test_png_gray16[pikepdf] - ValueError: could not ...
       > FAILED src/img2pdf_test.py::test_tiff_cmyk8[internal] - ValueError: could not...
       > FAILED src/img2pdf_test.py::test_tiff_cmyk8[pikepdf] - ValueError: could not ...
       > = 8 failed, 277 passed, 4 skipped, 12 deselected, 1 warning in 84.48s (0:01:24) =
```
### Notify maintainers

@veprbl @dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[annaaurora@LenOwO:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.62, NixOS, 22.11 (Raccoon), 22.11.20220824.b784c5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191359
