From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LuaLaTeX luaotfload fails to find a font
Date: Fri, 08 Jul 2022 05:49:27 +0000
Message-ID: <180639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180639
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`lualatex` fails because it can't find a character in the default font, because the default font is null, because `luaotfload` fails to load `fontloader` module `basics-gen`, because there is no writable system cache.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write `test1.tex`: `Hello world \bye`.
2. Write `test2.tex`: `\documentclass{article} \begin{document} Hello world \end{document}`
3. Write a `flake.nix`:
```
{
  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in
  {
    packages.${system}.default = pkgs.stdenvNoCC.mkDerivation {
        name = "test";
        src = ./.;
        buildInputs = [
            (pkgs.texlive.combine {
                inherit (pkgs.texlive) scheme-basic collection-luatex;
            })
        ];
        buildPhase = ''
            mkdir $out
            # Test raw LuaTeX (succeeds)
            luatex   -interaction=nonstopmode -output-format=pdf -output-directory=$out ./test1.tex;

            # Test LuaLaTeX (fails)
            lualatex -interaction=nonstopmode -output-format=pdf -output-directory=$out ./test2.tex;
        '';
        phases = [ "unpackPhase" "buildPhase" ];
    };
  };
}
```
4, Run `nix build -L`

Observe that raw LuaTeX document compiles, but the LuaLaTeX document fails to compile:
```
test> luaotfload | load : FATAL ERROR
test> luaotfload | load :   × Failed to load "fontloader" module "basics-gen".
test> luaotfload | load :   × Error message:
test> luaotfload | load :     × "...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:301: system : no writeable cache path, quiting".
test> stack traceback:
test>   ...ed-2021/share/texmf/tex/luatex/luaotfload/luaotfload.lua:200: in local 'load_fontloader_module'
test>   ...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:303: in upvalue 'init_main'
test>   ...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:590: in function 'luaotfload-init.lua'
test>   ...ed-2021/share/texmf/tex/luatex/luaotfload/luaotfload.lua:322: in field 'main'
test>   [\directlua]:1: in main chunk
test> ...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:301: system : no wr
test> iteable cache path, quiting
test> stack traceback:
test>   [C]: in function 'error'
test>   ...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:301: in function '
test> os.exit'
test>   ...ed-2021/share/texmf/tex/luatex/luaotfload/luaotfload.lua:203: in local 'loa
test> d_fontloader_module'
test>   ...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:303: in upvalue 'i
test> nit_main'
test>   ...21/share/texmf/tex/luatex/luaotfload/luaotfload-init.lua:590: in function '
test> luaotfload-init.lua'
test>   ...ed-2021/share/texmf/tex/luatex/luaotfload/luaotfload.lua:322: in field 'mai
test> n'
test>   [\directlua]:1: in main chunk.
test> <everyjob> ...ring \\def\string \\encodingdefault{OT1}')end }
test>                                                   \let \f@encoding \encoding...
<snip>
test> Missing character: There is no H (U+0048) in font nullfont!
test> Missing character: There is no e (U+0065) in font nullfont!
test> Missing character: There is no l (U+006C) in font nullfont!
test> Missing character: There is no l (U+006C) in font nullfont!
test> Missing character: There is no o (U+006F) in font nullfont!
test> Missing character: There is no , (U+002C) in font nullfont!
test> Missing character: There is no w (U+0077) in font nullfont!
test> Missing character: There is no o (U+006F) in font nullfont!
test> Missing character: There is no r (U+0072) in font nullfont!
test> Missing character: There is no l (U+006C) in font nullfont!
test> Missing character: There is no d (U+0064) in font nullfont!
test> Missing character: There is no ! (U+0021) in font nullfont!
test> Missing character: There is no 1 (U+0031) in font nullfont!
```
### Notify maintainers

@veprbl

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-46-generic, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixpkgs"`
 - channels(sam): `"home-manager, nixpkgs-22.11pre384163.18de53ca965"`
 - nixpkgs: `/home/sam/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180639
