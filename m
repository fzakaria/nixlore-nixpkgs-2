From: "guilhermehas" <guilhermehas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Bug_compiling_using_Agda_when_Unicode_=E2=9F=A8=E2=9F=A9_is_in_?= =?utf-8?q?file_system?=
Date: Thu, 12 May 2022 20:12:08 +0000
Message-ID: <172752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172752
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Agda can't compile files their names have Unicode ⟨⟩ on them.

### Steps To Reproduce
Just run `nix build` in this file:
```nix
{
  description = "Agda bug";

  inputs.nixpkgs.url = github:NixOS/nixpkgs/nixos-21.11;

  outputs = { self, nixpkgs }:
    let system = "x86_64-linux";
        pkgs = import nixpkgs { inherit system; };
        unicode = "⟨⟩";
    in {
      defaultPackage.x86_64-linux = with pkgs;
        stdenv.mkDerivation {
          name = "Agda-bug";
          src = ./.;
          buildInputs = [ agda ];
          buildPhase = ''
            cat >> Everything.agda <<EOF
            import ${unicode}
            EOF
            touch ${unicode}.agda
            ls
            cat Everything.agda
            agda Everything.agda
          '';
          installPhase = ''touch $out && cat Everything.agda >> $out && ls >> $out'';
        };
    };
}
```
### Expected behavior
It should compile like in this file:
https://github.com/agda/cubical/blob/master/Cubical/Syntax/%E2%9F%A8%E2%9F%A9.agda

### Notify maintainers
@abbradar @Ericson2314 @turion @alexarice @neosimsim @Fuuzetsu @zimbatm @AndersonTorres @roberth @TilCreator @globin
```console
[user@system:~]$ nix build
error: builder for '/nix/store/hqqf7c9lkjs0ip9ps1rd86i6xjc1bmxw-Agda-bug.drv' failed with exit code 42;
       last 10 log lines:
       > source root is 0c6bpyd78b0pgy7hm869jwdwk5jhd9si-source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       >  Everything.agda   flake.lock   flake.nix  ''$'\342\237\250\342\237\251''.agda'
       > import ⟨⟩
       > Checking Everything (/build/0c6bpyd78b0pgy7hm869jwdwk5jhd9si-source/Everything.agda).
       > /build/0c6bpyd78b0pgy7hm869jwdwk5jhd9si-source/Everything.agda:1,1-10
       > Failed to find source of module
       For full logs, run 'nix log /nix/store/hqqf7c9lkjs0ip9ps1rd86i6xjc1bmxw-Agda-bug.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172752
