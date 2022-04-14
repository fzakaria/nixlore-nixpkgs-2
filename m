From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: why3: withProvers doesn't configure correctly
Date: Thu, 14 Apr 2022 15:33:02 +0000
Message-ID: <168644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168644
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `why3.withProvers [ z3 alt-ergo ]` I'd expect `why3 --list` to show Z3 and Alt-Ergo.

### Steps To Reproduce

Steps to reproduce the behavior:

(make sure https://github.com/NixOS/nixpkgs/pull/168643 is merged or check out my branch)

1. `rm -f ~/.why3.conf`
2. `nix build --impure --expr 'with import <nixpkgs> {}; why3.withProvers [ z3 alt-ergo ]'`
3. `result/bin/why3 --list-provers`
```
Known provers:
```
### Expected behavior

I'd expect `Z3` and `Alt-Ergo` to be listed.

### Solution

The `withProvers` derivation does `--extra-config`: https://github.com/NixOS/nixpkgs/blob/cb80b946a4eecc7f3ed59c3cceb5ef6cb23c7d86/pkgs/applications/science/logic/why3/with-provers.nix#L30

It should do `--config` instead to overwrite the config completely.

### Notify maintainers

@thoughtpolice @vbgl

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(bouke): `"darwin, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/bouke/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168644
