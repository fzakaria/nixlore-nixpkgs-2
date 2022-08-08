From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: Substitute path to mysqldump
Date: Mon, 08 Aug 2022 16:27:24 +0000
Message-ID: <180768.rc940436346@nixpkgs.nixlore.dev>
In-Reply-To: <180768.patch.f6c77b183fc8@nixpkgs.nixlore.dev>
References: <180768@nixpkgs.nixlore.dev> <180768.patch.f6c77b183fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180768#discussion_r940436346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/snipe-it/default.nix b/pkgs/servers/web-apps/snipe-it/default.nix
> @@ -13,6 +13,7 @@ let
>        ln -s ${dataDir}/public/uploads $out/public/uploads
>        ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
>        chmod +x $out/artisan
> +      substituteInPlace config/database.php --replace "/usr/local/bin" "${mariadb}/bin"

This should be done in postPatch.

Also replacing every occurrence  of ``/usr/local/bin`` with the path to mariadb is a bad idea. Please add the executable or at least the beginning of it to not accidentally match something else.
