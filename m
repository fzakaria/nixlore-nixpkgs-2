From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix creates derivations with broken symlinks among their contents
Date: Mon, 15 Aug 2022 16:30:48 +0000
Message-ID: <186812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186812
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
During the configure phase, mkYarnPackage runs:

```
ln -s deps/${pname} node_modules/${pname}
```

...thereby creating a symlink named `$out/libexec/${pname}/node_modules/${pname}`.

This symlink points to `$out/libexec/${pname}/node_modules/deps/${pname}`. _However, this destination does not exist_; the actually existing location is `$out/libexec/${pname}/deps/${pname}`, _without a `/node_modules` path element_; a `../` element would be needed for a regular pname, or `../../` for a scoped one.

This reproduces even when yarn2nix is building itself:

```console
$ find /nix/store/2jq8r1zwwq20fj4hcpq0g2q1dpfkmyv8-yarn2nix-1.0.0/ -type l ! -exec test -e '{}' ';' -exec ls -ld -- {} +
lrwxr-xr-x 1 root wheel 93 Dec 31  1969 /nix/store/2jq8r1zwwq20fj4hcpq0g2q1dpfkmyv8-yarn2nix-1.0.0/libexec/yarn2nix/deps/yarn2nix/node_modules -> /nix/store/fr09g5968gg16f43v6kzi4a6sgq1rakp-yarn2nix-modules-1.0.0/deps/yarn2nix/node_modules
lrwxr-xr-x 1 root wheel 13 Dec 31  1969 /nix/store/2jq8r1zwwq20fj4hcpq0g2q1dpfkmyv8-yarn2nix-1.0.0/libexec/yarn2nix/deps/yarn2nix/yarn2nix -> deps/yarn2nix
```

This is harmless for derivations -- like yarn2nix itself -- where none of these links are actually needed at build time. However, some others attempt to traverse them during build, resulting in ENOENT failures during `Module.load`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build the yarn2nix derivation without modifications
2. Search for broken symlinks with `find ${nixpkgs.yarn2nix} -type l ! -exec test -e '{}' ';' -exec ls -ld -- {} +`
3. Observe non-empty output

### Expected behavior
mkYarnPackage should not generate output derivations with broken symlinks.

### Notify maintainers
@moretea

### Metadata

Note that this was observed in a flake that explicitly pinned nixpkgs-22.05.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(chaduffy): `"nixpkgs-22.05-darwin, nixpkgs-unstable"`
 - channels(root): `"nixpkgs-22.05-darwin, nixpkgs-unstable"`
 - nixpkgs: `/Users/chaduffy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186812
