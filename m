From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: migrate to use AppImage
Date: Mon, 11 Jan 2021 23:17:00 +0000
Message-ID: <109020.rc555400602@nixpkgs.nixlore.dev>
In-Reply-To: <109020.rc555111010@nixpkgs.nixlore.dev>
References: <109020@nixpkgs.nixlore.dev> <109020.rc555111010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109020#discussion_r555400602
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -1,46 +1,23 @@
> [...]
> -  version = "0.7.7";
> -in stdenv.mkDerivation rec {
> +  mkRambox = opts: callPackage (import ./rambox.nix opts) { };
> +in mkRambox rec {
>    pname = "rambox";
> -  inherit version;
> +
> +  version = "0.7.7";

Fixed in both.
