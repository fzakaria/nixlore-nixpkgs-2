From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgConfigModules` testing without boilerplate
Date: Tue, 07 Feb 2023 17:31:53 +0000
Message-ID: <215162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215162
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See https://github.com/NixOS/nixpkgs/blob/6e4a1b18d995605b95365387d3752e279a2c2ccc/doc/languages-frameworks/pkg-config.section.md?plain=1#L23

We currently have a pattern where every package wishing to test its `meta.pkgConfigModules` must have the same
```nix
passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
```
line of boilerplate.

Using `finalAttrs` rather than `rec { ... }` with `mkDerivation` is good, but this line is not so good. The problem is getting rid in the most obviously way would require injecting more deps (`pkg-config`) and logic into `mkDerivation` which is very non-modular.

We would want something like setup hooks but at the Nix level to mix more logic to a package at eval time without cluttering stdenv.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215162
