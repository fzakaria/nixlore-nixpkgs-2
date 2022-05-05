From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdepend: init at 2.10.3
Date: Thu, 05 May 2022 23:12:45 +0000
Message-ID: <170614.rc866385340@nixpkgs.nixlore.dev>
In-Reply-To: <170614.rc865205097@nixpkgs.nixlore.dev>
References: <170614@nixpkgs.nixlore.dev> <170614.rc865205097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170614#discussion_r866385340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pdepend/default.nix b/pkgs/development/php-packages/pdepend/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = "
> +      PHP Depend is an adaptation of the established Java
> +      development tool JDepend. This tool shows you the quality
> +      of your design in terms of extensibility, reusability and
> +      maintainability.
> +    ";
> +    maintainers = teams.php.members;
> +    platforms = platforms.all;

Setting platforms.all is technically not correct because php does not support everything in all. Python solves this by defaulting to linux+darwin when platforms is undefined. This could be done for php packages, too. I think it could be done here https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/php-packages.nix#L127-L130
