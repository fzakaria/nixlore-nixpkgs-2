From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes + podman/cri-o: dependency can not be built
Date: Tue, 20 Jul 2021 15:53:06 +0000
Message-ID: <130804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130804
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to enable both kubernetes and podman, or trying to swithch kubernetes from `containerd` to `cri-o` will fail to build

**To Reproduce**
Steps to reproduce the behavior:
1. nixos conf included to cause the problem:
```
{ config, pkgs, ... }:
let
  kubeMasterIP = "YOUR_EXTERNAL_IP";
  kubeMasterHostname = "MYHOSTNAME";
in
{
  # resolve master hostname
  networking.extraHosts = "${kubeMasterIP} ${kubeMasterHostname}";

  # packages for administration tasks
  environment.systemPackages = with pkgs; [
    kompose
    kubectl
    kubernetes
  ];

  virtualisation = {
#     docker.enable = true;
    podman = {
      enable = true;
#      dockerCompat = true;
#      dockerSocket.enable = true;
    };
    cri-o = {
      enable = true;
    };
  };

  services.kubernetes = {
    roles = ["master" "node"];
    masterAddress = kubeMasterHostname;
    apiserverAddress = "https://${kubeMasterHostname}:1443";
    easyCerts = true;
  };
}
```

The error is something like: 
```
created 10687 symlinks in user environment
building '/nix/store/amzs8x7lj8wmx066cpi9c4cg1a8f669f-dbus-1.drv'...
building '/nix/store/nzr3x23zzli54wfayccrssl4sf8sfzvm-unit-polkit.service.drv'...
building '/nix/store/mwr991khpq788hhy9piwj8nc3h1fnkb0-unit-systemd-fsck-.service.drv'...
building '/nix/store/glldjpmshciir0l4bnz4qf7940dxzk71-unit-dbus.service.drv'...
building '/nix/store/k39wcndq2b9a8fsj9hwvmpiy13289mgc-unit-dbus.service.drv'...
building '/nix/store/dcahfd7rr6sbjayp858nik0lr8qi7sza-system-units.drv'...
building '/nix/store/npvr0nyrjq7lzkvba78snnl1d1j66fqx-user-units.drv'...
building '/nix/store/si1b0lgvsbl7mhan9n3jy7lbppvwqr77-etc.drv'...
ln: failed to create symbolic link '/nix/store/4ywr7ff5swk09mv9p2rn76il7nggz5rn-etc/etc/cni/net.d/87-podman-bridge.conflist': Permission denied
builder for '/nix/store/si1b0lgvsbl7mhan9n3jy7lbppvwqr77-etc.drv' failed with exit code 1
cannot build derivation '/nix/store/5bxjk779bd4jj8f2i0qdn4cb5z2yp42i-nixos-system-multivac-21.11pre302501.b59c06dc92f.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5bxjk779bd4jj8f2i0qdn4cb5z2yp42i-nixos-system-multivac-21.11pre302501.b59c06dc92f.drv' failed
```

Similar errors (always link for `etc/cni/net.d`) are triggered with `podman` and `cri-o`, but `docker.enable` does not give problems

**Expected behavior**
`nixos-rebuild build` completes successfully. (ignore kubernetes actually working or not for now)

**Additional context**

nixos on raspberrypi4, aarch64, unstable

Note that the minimal given configuration might not give a tuned or working kubernetes cluster, but I wanted to test cri-o and podman compatibility, and I am stuck before that

**Notify maintainers**
from podman: @adisbladis @saschagrunert @vdemeester @zowoq
kubernetes: ??

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130804
