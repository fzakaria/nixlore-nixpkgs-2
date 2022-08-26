From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Fri, 26 Aug 2022 20:07:00 +0000
Message-ID: <185507.rc956413089@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc950886271@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc950886271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r956413089
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -, version? "2.097.2"
> -, dmdSha256? "16ldkk32y7ln82n7g2ym5d1xf3vly3i31hf8600cpvimf6yhr6kb"
> -, druntimeSha256? "1sayg6ia85jln8g28vb4m124c27lgbkd6xzg9gblss8ardb8dsp1"
> -, phobosSha256? "0czg13h65b6qwhk9ibya21z3iv3fpk3rsjr3zbcrpc2spqjknfw5"
> +, version? "2.100.1"
> +, dmdSha256? "sha256-14lCwD1jxDd1r29Wt/QQ0mvUAfCE0vhiJNlLIFeTz7Q="
> +, druntimeSha256? "sha256-qXvY1ECN4mPwOGgOE1FWwvxoRvlSww3tGLWgBdhzAKo="
> +, phobosSha256? "sha256-PcQdNfaoVyTXdDj65Xd2EMh6X2i/P9vOid5zAXThreM="

>  If this is a leftover from past times and the Dlang ecosystem should be fine with just 1 version of these then I think we should move this into the derivation body in both and simplify away all those version checks in dmd, if it's still required or there are other objections then I'd refactor this so dmd handles it like ldc does

It is there on purpose. See [here](https://github.com/NixOS/nixpkgs/pull/152988). But that refactoring sounds like a good idea. Obviously there are three hashes instead of one in DMD (two in the future, since druntime has been merged to dmd in the latest master). Also i'd prefer to have the bootstrap argument in topmost parameter list, but I'm not strict about that.
