From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup with NixOS causes an cc linker error
Date: Sun, 15 Nov 2020 07:18:11 +0000
Message-ID: <103642.c727527412@nixpkgs.nixlore.dev>
In-Reply-To: <103642@nixpkgs.nixlore.dev>
References: <103642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103642#issuecomment-727527412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you see is that it cannot find a C compiler.
Our C/C++ compiler infrastructure requires a nix-shell:
```
with import <nixpkgs> {}:
mkShell {
  # this way you could also load rustup with the nix-shell as well... rather
  # than installing it globally.
  #buildInputs [ rustup ];
}
```
```
$ nix-shell
nix-shell> echo $CC
nix-shell> cargo build
```
Also it feasible to hard code a c compiler into cargo, I rather don't want to do this since it makes it hard to use a different compiler. Also almost any C library would require a nix-shell anyway in order fo the C compiler to be able to pick it up. If you need a better workflow for automatically loading a nix-shell have a look at [direnv's nix-shell integration](https://github.com/direnv/direnv/wiki/Nix).
Our wiki also contains further information on how [C/C++](https://nixos.wiki/wiki/C) are integrated into nixpkgs.
