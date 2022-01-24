From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildHex function does not work when builder is provided
Date: Mon, 24 Jan 2022 04:06:34 +0000
Message-ID: <156430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156430
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a builder is explicitly passed into buildHex, it fails to evaluate. When builder is not provided, it evaluates successfully.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a package definition that uses buildHex.
2. Try to evaluate.

### Expected behavior
The package definition should evaluate to a derivation.

### Additional context
The following example shows a failing package with the builder explicitly provided, followed by a successful evaluation with the default builder (which is the same):

```console
nix-repl> with beamPackages; buildHex {
              builder = buildRebar3;
              name = "unicode_util_compat";
              version = "0.7.0";
              sha256 = "08952lw8cjdw8w171lv8wqbrxc4rcmb3jhkrdb7n06gngpbfdvi5";
          }
error: cannot coerce a set to a string

       at /nix/store/vx7lyj4ajzgxccc0akxchkz1swlynhjp-nixos-22.05pre342264.5b091d4fbe3/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
«derivation
nix-repl> with beamPackages; buildHex {
              name = "unicode_util_compat";
              version = "0.7.0";
              sha256 = "08952lw8cjdw8w171lv8wqbrxc4rcmb3jhkrdb7n06gngpbfdvi5";
          }
«derivation /nix/store/z1x28xzckl2z1lshcybrrg3zfws5kcl9-unicode_util_compat-0.7.0.drv»

nix-repl> with beamPackages; buildHex {
              name = "unicode_util_compat";
              version = "0.7.0";
              sha256 = "08952lw8cjdw8w171lv8wqbrxc4rcmb3jhkrdb7n06gngpbfdvi5";
          }
«derivation /nix/store/z1x28xzckl2z1lshcybrrg3zfws5kcl9-unicode_util_compat-0.7.0.drv»
```

### Notify maintainers
@gleber @ericbmerritt 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(ydlr): `"nixos-22.05pre347261.6d8215281b2"`
 - channels(root): `"nixos-22.05pre342264.5b091d4fbe3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156430
