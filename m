From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgoban: init at 3.5.23
Date: Sat, 17 Jul 2021 19:20:01 +0000
Message-ID: <130285.rc671733862@nixpkgs.nixlore.dev>
In-Reply-To: <130285.rc670656672@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev> <130285.rc670656672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285#discussion_r671733862
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, stdenv
> +, writers
> +, fetchurl
> +, adoptopenjdk-jre-bin
> +, ver ? "3.5.23"
> +, hash ? "0srw1hqr9prgr9dagfbh2j6p9ivaj40kdpyhs6zjkg7lhnnrrrcv" }:
> +let
> +  cgoban_jar = stdenv.mkDerivation rec {

Without the double derivation i"m having a very hard time with the launcher script. `writeBash` doesn't have the path to `$out` at the time that I define it. I can investigate whether I can make a launcher script like this with `makeWrapper`.
