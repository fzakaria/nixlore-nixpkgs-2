From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Unstable: cannot build Libreoffice due to a missing package
Date: Fri, 27 Jan 2023 10:26:56 +0000
Message-ID: <212937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212937
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After update to the channel, I can no longer build because Libreoffice doesn't have binary cache and its compilation fails at the very beginning. It says it misses mdds-2.0 package

```
error: builder for '/nix/store/ag2ibpx124yh0lj6dgffd4yap2fmfkmj-libreoffice-7.3.7.2.drv' failed with exit code 1;
       last 10 log lines:
       > configure: error: Package requirements (mdds-2.0 >= 2.0.0) were not met:
       >
       > No package 'mdds-2.0' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables MDDS_CFLAGS
       > and MDDS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/ag2ibpx124yh0lj6dgffd4yap2fmfkmj-libreoffice-7.3.7.2.drv'.
error: 1 dependencies of derivation '/nix/store/damv46qg69z04d829b1jg2cfag8w0xi3-libreoffice-7.3.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bbmcasz2rvdp7lm1nka3idm84nc79iqk-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qsdzn8vxb8gbfwl3n32xq8hfklymg2qa-etc.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add libreoffice to a packages list
2. nixos-rebuild

### Expected behavior
Build successfully

### Additional context
Add any other context about the problem here.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
-> % nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.19, NixOS, 23.05 (Stoat), 23.05.20230120.5ed4819`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(dominik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212937
