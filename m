From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support/substitute does not allow spaces in arguments
Date: Tue, 21 Jun 2022 12:49:28 +0000
Message-ID: <178438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178438
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The substitute in stdenv allows strings containing spaces to be substituted. The build-support wrapper does not.

### Steps To Reproduce
Steps to reproduce the behavior:
```
jamie@chronos (zsh) in /dev/shm
<I> ➜ echo "hello world" > file
jamie@chronos (zsh) in /dev/shm
<I> ➜ nix repl
Welcome to Nix 2.9.1. Type :? for help.

nix-repl> :l <nixpkgs>
Added 16591 variables.

nix-repl> :b substitute {src = /dev/shm/file; replacements = ["--replace" "hello" "goodbye"];}

This derivation produced the following outputs:
  out -> /nix/store/b2khfmbdvyihy6v872ifm1cfzvgakdh1-file

nix-repl> :b substitute {src = /dev/shm/file; replacements = ["--replace" "hello world" "goodbye world"];}
error: builder for '/nix/store/srxr4wxkmr6swi0fly7inip7l0y9cw3d-file.drv' failed with exit code 1;
       last 1 log lines:
       > substituteStream(): ERROR: Invalid command line argument: goodbye
       For full logs, run 'nix log /nix/store/srxr4wxkmr6swi0fly7inip7l0y9cw3d-file.drv'.
[0 built (1 failed)]
```
### Expected behavior
It should produce the same result as the following derivation:
```nix
with import <nixpkgs> {};
  stdenv.mkDerivation {
    name = "file";
    src = /dev/shm;
    dontBuild = true;
    patchPhase = ''
      substituteInPlace file \
        --replace "hello world" "goodbye world"
    '';
    installPhase = ''
      install -Dm644 file $out
    '';
  }
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@virusdave (not listed as a maintainer, but wrote the code: #73712 )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178438
