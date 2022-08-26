From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Fri, 26 Aug 2022 23:05:17 +0000
Message-ID: <185507.rc956491136@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc950886271@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc950886271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r956491136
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

I see, thanks for the explanation. I've made DMD similar to LDC w/r/t the generic/default split.

I've tested the oldest DMD version in your oldDDerivations repo and with the generic.nix I'm proposing here, it additionally needs `git` in `nativeBuildInputs` and `unzip` in `checkInputs`, which 2.100.1 (and maybe some less-recent versions too) doesn't need anymore. Should I check when they stopped being requirements and add them as version-specific dependencies?
