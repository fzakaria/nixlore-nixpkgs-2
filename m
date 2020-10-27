From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmg: init at j27m
Date: Tue, 27 Oct 2020 19:46:00 +0000
Message-ID: <101868.rc512982557@nixpkgs.nixlore.dev>
In-Reply-To: <101868@nixpkgs.nixlore.dev>
References: <101868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101868#discussion_r512982557
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fasmg/bin.nix b/pkgs/development/compilers/fasmg/bin.nix
> @@ -0,0 +1,25 @@
> +{ stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

You can use `fetchzip` with `postFetch` instead of `stdenvNoCC.mkDerivation`, since all you need is just copy downloaded files to `$out`. For example, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/norwester/default.nix.
