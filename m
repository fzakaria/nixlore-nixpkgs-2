From: "LoganWalls" <LoganWalls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Citeproc executable not available without override
Date: Mon, 17 Oct 2022 21:16:51 +0000
Message-ID: <196469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196469
X-GitHub-Login: LoganWalls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`haskellPackages.citeproc` does not provide an executable (for example, entering a nix shell and calling `citeproc -h` fails with `citeproc: command not found`

### Steps To Reproduce
1. Run `nix-shell -p 'haskell.lib.justStaticExecutables haskellPackages.citeproc' --run 'citeproc -h'`

### Expected behavior
The `citeproc` executable should be available without an override.

### Additional context
I posted about this issue in the [discourse](https://discourse.nixos.org/t/haskell-executable-not-added-to-path-in-nix-shell/22554?u=loganwalls). @sternenseemann was very helpful and pointed out that upstream has disabled the executable by default – placing it behind a cabal flag.

He shared the following workaround (which works for me):
```console
nix-shell -p "with haskell.lib.compose; justStaticExecutables (addBuildDepends [ haskellPackages.aeson-pretty haskellPackages.text-icu ] (enableCabalFlag \"executable\" haskellPackages.citeproc))"
```

It would be nice if the executable were accessible without needing to alter the build dependencies and the flags, though. So I've opened this issue.

### Notify maintainers
@NixOS/haskell

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(logan): `"home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/logan/.nix-defexpr/channels/nixpkgs`
```

Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196469
