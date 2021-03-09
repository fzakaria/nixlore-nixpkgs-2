From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with maturinBuildHook during cross-compilation
Date: Tue, 09 Mar 2021 19:29:49 +0000
Message-ID: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm seeing an issue with `maturinBuildHook` on nixpkgs-unstable:
 - It's working great for x86.
 - It's working great for aarch64 when I'm on aarch64 hardware.
 - But, when I try to cross-compile for aarch64 on github actions by using qemu-user + binfmt, it doesn't seem to be able to find the python interpreter.

Here's an example:
https://github.com/rmcgibbo/pyfst/runs/2069161961?check_suite_focus=true

![image](https://user-images.githubusercontent.com/641278/110525922-2dd81700-80e3-11eb-93a9-f6ad8c4a3704.png)

Here's how I set up the cross-compilation for aarch64 on github actions:
```
  aarch64:
    runs-on: ubuntu-20.04
    steps:
    - uses: cachix/install-nix-action@v12
      with:
        nix_path: nixpkgs=channel:nixos-unstable
    - run: |
         DEBIAN_FRONTEND=noninteractive
         sudo apt-get update -q -y && sudo apt-get install -q -y qemu-system-aarch64 qemu-efi binfmt-support qemu-user-static
         mkdir -p ~/.config/nix
         sudo bash -c "echo system-features = aarch64-linux arm-linux >> /etc/nix/nix.conf"
    
    # Build
    - name: Build
      run: |
        OPTIONS="--option system aarch64-linux
                 --option sandbox false
                 --extra-platforms aarch64-linux"
        nix-build $OPTIONS ...
```

I've used this method to build aarch64 python packages, rust binaries, C++ code, etc, so I'm fairly sure that this is somehow specific to maturin/maturinBuildHook.

**Notify maintainers**
@danieldk 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - maturinBuildHook
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115601
