From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `enableDebugging` does not work anymore: `error: attribute 'override' missing`
Date: Sun, 05 Sep 2021 07:49:18 +0000
Message-ID: <136756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136756
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried to build a `nixpkgs` package with debug symbols today and failed. NixOS wiki and nixpkgs repository comments say the following should work:

### Steps To Reproduce
```
$ nix-build -E 'with import <nixpkgs> {}; enableDebugging hello'

error: attribute 'override' missing

       at /nix/store/0skp33kj13x8fyx141qbcfn5q6a4xghw-nixos-21.11pre312407.8a2ec31e224/nixos/pkgs/stdenv/adapters.nix:210:5:

          209|   keepDebugInfo = stdenv:
          210|     stdenv.override (old: {
             |     ^
          211|       mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre312407.8a2ec31e224"`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136756
