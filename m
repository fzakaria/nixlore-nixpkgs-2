From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xorg.libX11 doesn't compile
Date: Wed, 11 Nov 2020 01:44:47 +0000
Message-ID: <103195.c725074574@nixpkgs.nixlore.dev>
In-Reply-To: <103195@nixpkgs.nixlore.dev>
References: <103195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103195#issuecomment-725074574
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprising, as the breakage I encountered was down to the use of buildPackages.libc.static.

This has never built since `pkgsStatic` was created:

```nix
let pkgs = import ./. { };

in with pkgs.pkgsStatic;
runCommand "foo" {
  depsBuildBuild =
    [ buildPackages.stdenv.cc buildPackages.stdenv.cc.libc.static ];
} ''
  echo "int main() {}" > a.c
  gcc a.c
  ./a.out # This will segfault unless -static is passed to gcc
  touch "$out"
''
```

Perhaps that libX11 change removed -static from makekeys compilation?
