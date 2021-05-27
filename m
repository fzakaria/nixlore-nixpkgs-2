From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgsMusl.ocamlPackages.ocaml: Disable pie hardening on musl
Date: Thu, 27 May 2021 07:35:03 +0000
Message-ID: <124498.c849408361@nixpkgs.nixlore.dev>
In-Reply-To: <124498@nixpkgs.nixlore.dev>
References: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498#issuecomment-849408361
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI We don't enable pie on non-musl

So you are saying `pie` is enabled only on musl, and then disabled again in GHC and glibc:
```
~/build/nixpkgs/pkgs $ git grep 'isMusl "pie"'
development/compilers/ghc/8.10.4.nix:  hardeningDisable = [ "format" ] ++ lib.optional stdenv.targetPlatform.isMusl "pie";
development/compilers/ghc/8.8.4.nix:  hardeningDisable = [ "format" ] ++ lib.optional stdenv.targetPlatform.isMusl "pie";
development/compilers/ghc/9.0.1.nix:  hardeningDisable = [ "format" ] ++ lib.optional stdenv.targetPlatform.isMusl "pie";
development/compilers/ghc/head.nix:  hardeningDisable = [ "format" ] ++ lib.optional stdenv.targetPlatform.isMusl "pie";
development/libraries/glibc/default.nix:      ++ lib.optional stdenv.hostPlatform.isMusl "pie";
```

> stdenv.lib is deprecated. Please replace it with lib.

Sorry, of course. I cargo-culted from elsewhere. Fixed.
