From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emscripten/binaryen failing to build (so caches are also invalid)
Date: Wed, 24 Aug 2022 11:18:39 +0000
Message-ID: <188143.c1225582253@nixpkgs.nixlore.dev>
In-Reply-To: <188143@nixpkgs.nixlore.dev>
References: <188143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188143#issuecomment-1225582253
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work locally (as `shell.nix`):
```
with import <nixpkgs> { };
mkShell {

  name = "env";
  buildInputs = [
    (emscripten.override { binaryen = (binaryen.override { nodejs = nodejs-14_x; }); })
  ];

  shellHook = ''
    echo ":emscripten:"
  '';

}
```
```
$ nix-shell
...

------------------------------------------------------------------

emcc: supported targets: llvm bitcode, WebAssembly, NOT elf
(autoconf likes to see elf above to enable shared object support)


[nix-shell:]$
```
