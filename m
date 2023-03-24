From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman: fail to build images for other platforms
Date: Fri, 24 Mar 2023 02:20:30 +0000
Message-ID: <222830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222830
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Podman supports building packages for other platforms through build command like:
```sh
podman build --platform linux/amd64,linux/arm64 --manifest image-name .
```
Running this command will result in the following error (suppose sh used in the Dockerfile):
```
exec container process `/bin/sh`: Exec format error
```
This is because building images for another platform requires `qemu-user-static` package as said in the [doc](https://docs.podman.io/en/latest/markdown/podman-build.1.html#platform-os-arch-variant), which can't be found in nixpkgs.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a Dockerfile to run some command like (`apk add nodejs`) using alpine image
2. Run `podman build --platform linux/amd64,linux/arm64 --manifest image-name  .` to build it

### Expected behavior
It should build images for multiple platforms successfully.

### Notify maintainers

@zowoq @pennae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05pre463258.7067edc68c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222830
