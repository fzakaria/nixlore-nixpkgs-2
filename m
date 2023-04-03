From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support building `osrm-backend` on macOS
Date: Mon, 03 Apr 2023 21:17:12 +0000
Message-ID: <224535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224535
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build nixpkgs#osrm-backend --impure`

### Build log

```
error: builder for '/nix/store/phyfv3vv06g2qjm46f8ipvql840bcjva-luabind-0.9.1.drv' failed with exit code 1;
       last 10 log lines:
       > Jamroot:16: Unescaped special character in argument [luabind
       > Jamroot:16: Unescaped special character in argument DEBUG]
       > Jamroot:93: Unescaped special character in argument prefix:
       > Jamroot:94: Unescaped special character in argument includes:
       > Jamroot:95: Unescaped special character in argument lib:
       > Jamroot:96: Unescaped special character in argument candidates:
       > Jamroot:97: Unescaped special character in argument to:
       > error: at Jamroot:101
       > error: *** Unable to find Lua library.
       >
       For full logs, run 'nix log /nix/store/phyfv3vv06g2qjm46f8ipvql840bcjva-luabind-0.9.1.drv'.
error: 1 dependencies of derivation '/nix/store/5r0j9xn0w1h3l6bc3vvjabm7bv4828r8-osrm-backend-5.26.0.drv' failed to build
```

### Additional context

FWIW: my fix is here, https://github.com/juspay/nixpkgs/pull/1/files - but it is using a fork of `luabind`.  If somebody has the time to create a minimal patch on top of the current source, please feel free to. 
### Notify maintainers

@erictapen 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224535
