From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 17:36:50 +0000
Message-ID: <108055.rc634611136@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633968596@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633968596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634611136
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, nettle
> +, readline
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pihole-ftl";
> +  version = "5.7";

The above diff isn't quite right, since apparently we don't want to use `NIX_CFLAGS_COMPILE`: https://github.com/NixOS/nixpkgs/issues/79303. Changing it to just `CFLAGS` works fine as well, though. (I've edited the diff to make this change.)
