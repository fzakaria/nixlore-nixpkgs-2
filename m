From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.jaxlib: NVIDIA GPU not detected correctly
Date: Tue, 25 Jan 2022 21:06:41 +0000
Message-ID: <156767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156767
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The jax/jaxlib python packages are not detecting NVIDIA GPUs on EC2 instances running NixOS. This is due to other packages including `jaxlib` in their `propagatedBuildInputs` instead of `checkInputs`. I'll follow up with a PR to fix all of these instances.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run a g4dn.xlarge EC2 instance including the following in its `/etc/nixos/configuration.nix`
```nix
  # NVIDIA drivers, etc.
  nixpkgs.config.allowUnfree = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.opengl.enable = true;
```
2. Set up a `shell.nix` file as follows
```nix
let
  # Last updated: 1/17/2022. Check for new commits at status.nixos.org.
  pkgs = import (fetchTarball ("https://github.com/NixOS/nixpkgs/archive/bc59ba15b64d0a0ee1d1764f18b4f3480d2c3e5a.tar.gz")) { };
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    python3
    python3Packages.flax
    python3Packages.jax
    (python3Packages.jaxlib.override { cudaSupport = true; })
  ];
}
```
3. Note
```
❯ nix-shell shell.nix --run "python -c 'import jax; print(jax.devices())'"
WARNING:absl:No GPU/TPU found, falling back to CPU. (Set TF_CPP_MIN_LOG_LEVEL=0 and rerun for more info.)
[<jaxlib.xla_extension.Device object at 0x7f6a26b50270>]
```
OTOH, removing `flax` from shell.nix makes everything work just fine. This appears to be due to packages including `jaxlib` in their `propagatedBuildInputs` which creates multiple jaxlib editions in `$PYTHONPATH`:
```
❯ nix-shell shell.nix --run "echo \$PYTHONPATH | tr ':' '\n' | grep jaxlib"
/nix/store/2b9adfxqq0ix45q0qslhwwrl86z5jw97-python3.9-jaxlib-0.1.75/lib/python3.9/site-packages
/nix/store/qrddbps5cq62n2d0fg05dm73ykxzsyv3-python3.9-jaxlib-0.1.75/lib/python3.9/site-packages
```
This means the CPU version of jaxlib is clobbering the GPU-version. We need to remove `jaxlib` from the `propagatedBuildInputs` from all packages so that users have the choice of which version of jaxlib to use.

### Expected behavior
GPU to be automatically detected when the correct drivers are installed/configured.

### Screenshots
n/a

### Additional context
I initially suspected that this was related to the transition to a source-build of jaxlib in https://github.com/NixOS/nixpkgs/pull/151909, but that appears to be unrelated.

### Notify maintainers

@samuela @ndl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335376.610d4ea2750, nix-ld"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156767
