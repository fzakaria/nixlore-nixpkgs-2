From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Fri, 26 Aug 2022 17:00:59 +0000
Message-ID: <185507.rc956236252@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc950886271@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc950886271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r956236252
X-GitHub-Login: OPNA2608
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

Whitespace corrections have been applied.

I agree that it's worth to consider for consistency, but I don't have much knowledge about the Dlang ecosystem. Pinging some of the other compiler maintainers for advice: @ThomasMader @dukc.

Both `dmd` and `ldc` are written to sort-of accommodate multiple packaged from-source versions, yet only 1 version of each is packaged in-tree. If this is a leftover from past times and the Dlang ecosystem should be fine with just 1 version of these then I think we should move this into the derivation body in both and simplify away all those version checks in `dmd`, if it's still required or there are other objections then I'd refactor this so `dmd` handles it like `ldc` does:

https://github.com/NixOS/nixpkgs/blob/e5ab352d0911d86e3625c3af2b54fc16c4c5cff2/pkgs/development/compilers/ldc/generic.nix#L1-L6
https://github.com/NixOS/nixpkgs/blob/e5ab352d0911d86e3625c3af2b54fc16c4c5cff2/pkgs/development/compilers/ldc/default.nix#L1-L4
