From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-language-server for GHC 9.0.x compiled without hls-tactics-plugin
Date: Wed, 15 Jun 2022 13:45:06 +0000
Message-ID: <177759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177759
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`hls-tactics-plugin` is missing from `haskell-language-server-wrapper --list-plugins`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p haskellPackages.haskell-language-server`
2. `haskell-language-server-wrapper --list-plugins`
3. Observer the absence of `hsl-tactics-plugin`

### Expected behavior
The plugin should be present.

### Screenshots
```
$ haskell-language-server-wrapper --list-plugins
No 'hie.yaml' found. Try to discover the project type!
Run entered for haskell-language-server-wrapper(haskell-language-server-wrapper) Version 1.7.0.0 x86_64 ghc-9.0.2
Current directory: /home/ramses
Operating system: linux
Arguments: ["--list-plugins"]
Cradle directory: /home/ramses
Cradle type: Default

Tool versions found on the $PATH
cabal:          Not found
stack:          2.7.5
ghc:            9.0.2


Consulting the cradle to get project GHC version...
Project GHC version: 9.0.2
haskell-language-server exe candidates: ["haskell-language-server-9.0.2","haskell-language-server"]
Launching haskell-language-server exe at:/run/current-system/sw/bin/haskell-language-server-9.0.2
2022-06-15T13:42:57.468506Z | Info | No log file specified; using stderr.
LSPRecorderCallback
alternateNumberFormat
callHierarchy
changeTypeSignature
class
eval
floskell
fourmolu
ghcide-code-actions-bindings
ghcide-code-actions-fill-holes
ghcide-code-actions-imports-exports
ghcide-code-actions-type-signatures
ghcide-completions
ghcide-core
ghcide-hover-and-symbols
ghcide-type-lenses
haddockComments
hlint
importLens
moduleName
ormolu
pragmas
qualifyImportedNames
refineImports
rename
retrie
selectionRange
splice
```

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.11 (Raccoon), 22.11pre384739.90cd5459a1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(ramses): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177759
