From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Wed, 12 Apr 2023 14:06:24 +0000
Message-ID: <225152.c1505341431@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1505341431
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is still lacking the parsers in https://github.com/neovim/neovim/blob/56e4d79b280b2da1c8d9705d2f300cd93e955f53/cmake.deps/CMakeLists.txt#L135 otherwise you dont get this feature for instance https://youtu.be/3TRouzuWOuQ?t=25 so please dont report this to upstream. 
```
    postInstall = let
      runtimeFolder = symlinkJoin {
        name = "runtime-grammars";
        paths = [
          nvim-treesitter.builtGrammars.vimdoc
          nvim-treesitter.builtGrammars.lua
        ];

      };
      # this does not work, stow refuses to create absolute path symlinks 
      # ${stow}/bin/stow -d ${runtimeFolder} -t $out/share/nvim/runtime parser queries
    in ''
      echo "RUNTIME FOLDER: ${runtimeFolder}"
      cp -r ${runtimeFolder}/* $out/share/nvim/runtime
    '';
```
with this modification to pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix 
```
  vimdoc = (buildGrammar {
    language = "vimdoc";
    version = "0.0.0+rev=15c2fdc";
    src = fetchFromGitHub {
      owner = "neovim";
      repo = "tree-sitter-vimdoc";
      rev = "15c2fdcc57f51f1caef82fe75e1ffb733626dcae";
      hash = "sha256-pke1yxPfZt4hykmT76sHpk/LOQHfcH/oII7oZyU8m6U=";
    };
    meta.homepage = "https://github.com/neovim/tree-sitter-vimdoc";
  }).overrideAttrs(oa: {

    postInstall = ''

      ls -l $out
      mv $out/parser $out/tmp
      mkdir -p $out/parser
      mv $out/tmp $out/parser/vimdoc.so
      '';
  });
```
@figsoda is there a way to get nvim-treesitter.builtGrammars.vimdoc as a derivation with a format directly usable by neovim as done in my last snippet ? ie., a derivation with "parser/vimdoc.so" as output instead of "parser".
