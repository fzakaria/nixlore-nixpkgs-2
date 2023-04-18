From: "niyumard" <niyumard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Colision between gotools and snowflake package
Date: Tue, 18 Apr 2023 07:13:53 +0000
Message-ID: <226805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226805
X-GitHub-Login: niyumard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to install both *snowflake* and *gotools*

### Build log
```
building '/nix/store/65fqsjqqss7lp0h1qcj6dw7wacnrgzzh-home-manager-path.drv'...
error: collision between `/nix/store/ff9l7mjfjif8kh7zbqwnh91k1hhvq3xp-gotools-0.7.0/bin/server' and `/nix/store/57j37g7z5vcl2wfphcjfra3dbzlwrf14-snowflake-2.3.1/bin/server'
error: builder for '/nix/store/65fqsjqqss7lp0h1qcj6dw7wacnrgzzh-home-manager-path.drv' failed with exit code 25
error: 1 dependencies of derivation '/nix/store/bc2r6vr7dvgdz6ww7gahvmkx45pld3jz-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8ky23z51g3i7xrp8sqwhvrcc6ly5bnc8-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gxwk64r53c91hna5n4i88954702jrzwm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/al1v0v2wnxv3kg20aic3sxfcfvdclnbz-nixos-system-phone-22.11.3667.87edbd74246.drv' failed to build
```
### Additional context

I think the binary names for snowflake are confusing, `client` and `server` are too general to be used in either packages and they must be appended by some prefix.

### Notify maintainers

@lourkeur
@SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.23, NixOS, 22.11 (Raccoon), 22.11.3667.87edbd74246`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - channels(ali): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226805
