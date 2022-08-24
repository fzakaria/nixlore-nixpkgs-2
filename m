From: "Mechtecs" <Mechtecs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: #188084 breaks nixos profiles using NVIDIA video driver
Date: Wed, 24 Aug 2022 18:07:55 +0000
Message-ID: <188206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188206
X-GitHub-Login: Mechtecs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NVIDIA driver still sets _useGlamor_ option, which prohibits a nixos build using the master branch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build nixos system using master branch & nvidia video driver

### Expected behavior
Profile validates and builds.

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.3, NixOS, 22.11 (Raccoon), 22.11.20220824.f7124f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```console
$ nixos-rebuild dry-build
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error:
       Failed assertions:
       - The option definition `services.xserver.useGlamor' in `/nix/store/rw3blmd5ar6jmwsg8z6x6zd2jlp9ddd2-source/nixos/modules/hardware/video/nvidia.nix' no longer has any effect; please remove it.
       Option services.xserver.useGlamor was removed because it is unnecessary. Drivers that uses Glamor will use it automatically.
(use '--show-trace' to show detailed location information)
FAIL
```

### Notes
Introduced by #188084.
I guess removing [this line](https://github.com/NixOS/nixpkgs/blob/0b4b412714e798056424b5e01e04a8bf462a9859/nixos/modules/hardware/video/nvidia.nix#L263) would solve the problem. Currently testing this hotfix, but as I am no export on the matter, this is probably not the solution.
Fix can be found [here](https://github.com/Mechtecs/nixpkgs/tree/fix/nvidia). Currently rebuilding 3000+ packages. If everything works, I would create a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188206
