From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: licenses.sspl cannot be used in allowlistedLicenses/blocklistedLicenses or shortName should link to lib.licenses atrrset
Date: Sat, 08 Jan 2022 18:28:18 +0000
Message-ID: <154031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154031
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Looks like `blocklistedLicenses`/`allowlistedLicenses` require referenced licenses `shortName` to match attribute name of `lib.licenses`.
This is broken for SSPL license and for some packages that have inline license attrset.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `nixpkgs.config.blocklistedLicenses = [ pkgs.lib.licenses.sspl ];` (can use also `allowlistedLicenses`) in NixOS global configuration.
2. Try to build configuration.

### Expected behavior
* Can build your system unless it references package with license `sspl` (I guess Mongodb related stuff) and which is referenced in `blocklistedLicenses`.

* Can reference licenses in-lined in packages . E.g. `pkgs.ntp.meta.license` (or its direct value)

https://github.com/NixOS/nixpkgs/blob/048fd95f106ef4dca58ff01159207a027ab612d9/pkgs/tools/networking/ntp/default.nix#L33-L36

### Screenshots
```
error: ‘SSPL’ is not an attribute of lib.licenses

       … while evaluating anonymous lambda

       at /nix/store/9lx5wss5ky22gjfwwr2ia2h6h6f039qb-source/pkgs/stdenv/generic/check-meta.nix:23:20:

           22|   onlyLicenses = list:
           23|     lib.lists.all (license:
             |                    ^
           24|       let l = lib.licenses.${license.shortName or "BROKEN"} or false; in

       … from call site
...
       at /nix/store/9lx5wss5ky22gjfwwr2ia2h6h6f039qb-source/pkgs/stdenv/generic/check-meta.nix:31:14:

           30|     if lib.mutuallyExclusive allowlist blocklist then
           31|       assert onlyLicenses allowlist; assert onlyLicenses blocklist; true
             |              ^
           32|     else

       … while evaluating 'checkValidity'
...
       at /nix/store/9lx5wss5ky22gjfwwr2ia2h6h6f039qb-source/lib/attrsets.nix:369:15:

          368|       inherit name;
          369|       value = f name (catAttrs name sets);
             |               ^
          370|     }) names);

       … while evaluating the attribute 'ssh'
```
### Additional context

This was found out in attempt to use pre-approved list of "safe" open source licenses by adding in `blocklistedLicenses` all that are not on the list but present in `lib.licenses`. But `sspl` have next definition (notice upper case in `shortName`):
https://github.com/NixOS/nixpkgs/blob/048fd95f106ef4dca58ff01159207a027ab612d9/lib/licenses.nix#L757-L759

In order to fully implement pre-approved "allow list" (different from `allowlistedLicenses`) it is required to be able to reference licenses that are in package meta but not in `lib.licenses`.

### Notify maintainers

MongoDB maintainers: @bluescreen303 @offline @cstrahan

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
zsh%  nix run nixpkgs\#nix-info -- -m
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.334684.1158f346391"`
 - channels(nikolay): `"nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154031
