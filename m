From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nls
Date: Sat, 07 Oct 2023 06:50:24 +0000
Message-ID: <259532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259532
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nls` on unstable

### Build log
```
Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
1604c1604
< version = "1.2.2"
< version = "1.2.2"
---
> version = "1.2.1"
1669c1669
< version = "1.2.2"
---
> version = "1.2.1"
2049c2049
< version = "1.2.2"
---
> version = "1.2.1"
```
```
error: builder for '/nix/store/xjcwqk8vg8hisqj21bjy920bfwbh1gmj-nls-1.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: cargoHash or cargoSha256 is out of date
       >
       > Cargo.lock is not the same in /build/cargo-vendor-dir
       >
       > To fix the issue:
       > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the cargoHash field
       >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       >
       For full logs, run 'nix log /nix/store/xjcwqk8vg8hisqj21bjy920bfwbh1gmj-nls-1.2.2.drv'.
```
### Additional context

1.2.2 nickel was updated https://github.com/NixOS/nixpkgs/pull/258631 but preiously nickel + nls were updated in tandem https://github.com/NixOS/nixpkgs/pull/255266

The updater script should do both or neither it seems.

### Notify maintainers

@AndersonTorres @felschr @matthiasbeyer

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix run nixpkgs#nix-info -- "-m"                                                                                                
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231001.fdd898f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(toastal): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259532
