From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghdl-llvm can not link against zlib at runtime
Date: Tue, 08 Sep 2020 18:48:13 +0000
Message-ID: <97466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97466
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
$ghdl -a somecode.vhd
/nix/store/hrkc2sf2883l16d5yq3zg0y339kfw4xv-binutils-2.31.1/bin/ld: -lz kann nicht gefunden werden
collect2: Fehler: ld gab 1 als Ende-Status zurück
```

**To Reproduce**

1. nix-env -i ghdl-llvm  # or nix run ...
2. ghdl -a somecode.vhd


**Expected behavior**
ghdl compiles and runs the code


**Additional context**

`ghdl-llvm` uses LLVM as a backend to compile VHDL to a simulator executable for RTL simulation. It finally links its outputs using `ld` (via a call to gcc).
The problem is, that in this linking step it also wants to link `zlib`, which the linker can not find.

However, in a `nix-shell -p zlib` everything works as intended. Even a `nix-shell -p hello` and appending `-L/nix/store/ml4ipdnvc7pr07dr6i35831f7ffxny0k-zlib-1.2.11/lib`to NIX_LDPATH suffices.
I tried various (combinations) of `depsTargetTarget` and friends and also `makeWrapper`, but never got this to work.
I suspect that there is something in the setup hook of the nix-shell, but inspecting and comparing `env`s didn't get me any further.

Maybe someone could look into this or introduce me to the dark magic of `makeWrapper` and packaging compilers. (Looking at other compiler's .nix files also was a dead end for me.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97466
