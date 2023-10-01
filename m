From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `opencv4` and `scipy` cause `glibc` version conflicts with `cudaSupport`
Date: Sun, 01 Oct 2023 04:07:08 +0000
Message-ID: <258327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258327
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to import `opencv4` and `scipy` with `cuda` can cause `glibc` version conflicts.

### Steps To Reproduce
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/0396d3b0fb7f62ddc79a506ad3e6124f01d2ed0a";

  outputs = { nixpkgs, ... }: let
    reproduction = { pkgs, ... }: {
      nixpkgs.config = {
        allowUnfree = true;
        cudaSupport = true;

        # the cudaCapabilities line is probably not required for reproduction,
        # but I specify just a single capability version to reduce build time
        cudaCapabilities = [ "8.6" ];
      };

      environment.systemPackages = [(pkgs.python3.withPackages (ps: [
        ps.opencv4
        ps.scipy
      ]))];
    };
  in
  {
    nixosConfigurations.testing = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        { users.users.root.password = ""; }
        reproduction
      ];
    };
  };
}
```
```sh
nix build .#nixosConfigurations.testing.config.system.build.vm
result/bin/run-nixos-vm -nographic
```
Login as `root` (the password is empty) and then run
```sh
python -c "import cv2" # this is OK
python -c "import scipy.fft" # this is OK
python -c "import scipy.fft; import cv2" # this is also OK

python -c "import cv2; import scipy.fft" # Boom!
```
```python
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/5phig9ydshwkaka96xn6llxpfcsjyzrl-python3-3.10.12-env/lib/python3.10/site-packages/scipy/fft/__init__.py", line 92, in <module>
    from ._helper import next_fast_len
  File "/nix/store/5phig9ydshwkaka96xn6llxpfcsjyzrl-python3-3.10.12-env/lib/python3.10/site-packages/scipy/fft/_helper.py", line 3, in <module>
    from ._pocketfft import helper as _helper
  File "/nix/store/5phig9ydshwkaka96xn6llxpfcsjyzrl-python3-3.10.12-env/lib/python3.10/site-packages/scipy/fft/_pocketfft/__init__.py", line 3, in <module>
    from .basic import *
  File "/nix/store/5phig9ydshwkaka96xn6llxpfcsjyzrl-python3-3.10.12-env/lib/python3.10/site-packages/scipy/fft/_pocketfft/basic.py", line 6, in <module>
    from . import pypocketfft as pfft
ImportError: /nix/store/pfx4gg15nllsa6cwfhjnink1jr35dpfq-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/5phig9ydshwkaka96xn6llxpfcsjyzrl-python3-3.10.12-env/lib/python3.10/site-package)
```
### Expected behavior

No crashes

### Notify maintainers

I am not really sure, which of the 3 components in the reproduction is actually responsible (if any), so I am pinging the maintainers of all three.

cuda: @connorbaker @samuela @SomeoneSerge @NixOS/cuda-maintainers
opencv4: @basvandijk
scipy: @fridh @doronbehar

Also, this might be related to #220341 #226165

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258327
