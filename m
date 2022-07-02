From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sat, 02 Jul 2022 11:11:11 +0000
Message-ID: <144747.c1172880741@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1172880741
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't really had the time to make a better/smaller reproducer, but I seem to remember some eval issues when applying this, so I think we shouldn't merge this as-is.

Which eval issues are you refering since all the checks have passed?

BTW what about this smaller reproducer:
````nix
{ useFix ? false }:

let
  nixpkgs = if useFix then
    (builtins.fetchGit {
      url = "https://github.com/dguibert/nixpkgs";
      ref = "refs/heads/dg/fix-replacestdenv-coreutils";
    })
    else
    (builtins.fetchGit {
      url = "https://github.com/NixOS/nixpkgs";
      ref = "refs/heads/staging";
    });
in
import nixpkgs {
  config = {
    replaceStdenv = { pkgs }: let
      # Bootstrap a new stdenv that includes a modified glibc
      glibc = pkgs.glibc.overrideDerivation (old: {
        postInstall = old.postInstall + ''
          touch $out/MODIFIED_GLIBC
        '';
      });
      binutils = pkgs.binutils.override {
        libc = glibc;
      };
      gcc = pkgs.gcc.override {
        bintools = binutils;
        libc = glibc;
      };
    in
     builtins.trace "Enabling Custom Stdenv" pkgs.stdenv.override {
      cc = gcc;
      overrides = self: super: {
        inherit glibc binutils gcc;
      };
      allowedRequisites = pkgs.stdenv.allowedRequisites ++
        [ glibc.out glibc.dev glibc.bin binutils ];
    };
  };
}
````
Trying to build zlib on staging branch with the new stdenv including a modified glibc:
````sh
$ nix-build ./replaceStdenv.nix -A zlib
trace: Enabling Custom Stdenv
error: infinite recursion encountered

       at //builtin/derivation.nix:19:19:
(use '--show-trace' to show detailed location information)
````

and with this PR:

````sh
$ nix-build ./replaceStdenv.nix -A zlib --arg useFix true
trace: Enabling Custom Stdenv
these 5 derivations will be built:
  /nix/store/fkdsf4v540z6x2yih9s3m0hdj3z9q7w6-glibc-2.34-115.drv
  /nix/store/66lf3rh9yfa749ly8d3r6y13cmxs1722-binutils-wrapper-2.38.drv
  /nix/store/ys3nch468bsmqc2k7hx17ji27ix9bxc1-gcc-wrapper-11.2.0.drv
  /nix/store/a0wlkrmzzckajx7zjm6wi215x0i64p9b-stdenv-linux.drv
  /nix/store/9lc9dy9lni7fgh0l58yazxkxyadcnp7f-zlib-1.2.12.drv
building '/nix/store/fkdsf4v540z6x2yih9s3m0hdj3z9q7w6-glibc-2.34-115.drv'...
unpacking sources
unpacking source archive /nix/store/wjbv1k6yigmb280wrvc1gkv8cnrsacij-glibc-2.34.tar.xz
^Cerror: interrupted by the user
````
