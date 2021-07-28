From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-compute-runtime and intel-ocl are broken
Date: Wed, 28 Jul 2021 13:08:44 +0000
Message-ID: <131817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131817
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating to the latest unstable, I can no longer run OpenCL programs on my Intel processor.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Save the following program as `cl.c`:
```
#include <CL/cl.h>
#include <stdio.h>

int main() {
  // Find the number of platforms.
  cl_uint num_platforms = 0;
  clGetPlatformIDs(0, NULL, &num_platforms);

  printf("Got: %d\n", num_platforms);
  return 0;
}
```
2. Compile with `gcc -std=c99 -lm -lOpenCL cl.c -o cl` (requires opencl-headers)
3. Run with `./cl`

### Expected behavior

Before upgrading `cl` reported two devices. After upgrading it reports 0.

My `configuration.nix` contains the following:
```
  hardware.opengl = {
    enable = true;
    extraPackages = with pkgs; [
      vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
      intel-media-driver
      intel-ocl
      intel-compute-runtime
    ];
    driSupport32Bit = true;
  };
```
By using versions of `intel-ocl` and `intel-compute-runtime` from nixos-21.05 instead of nixos-unstable, I get the expected result.

### Notify maintainers

@gloaming @kierdavis

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11pre304626.8ecc61c91a5 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nix2105-21.05.1777.82151321eea, nixos-21.11pre304626.8ecc61c91a5, nixos-unstable"`
 - channels(munksgaard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131817
