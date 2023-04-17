From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 16:15:45 +0000
Message-ID: <225401.rc1168976605@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1168566836@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1168566836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168976605
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -191,7 +196,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>      php-parallel-lint = callPackage ../development/php-packages/php-parallel-lint { };
>  
> -    phpcbf = callPackage ../development/php-packages/phpcbf { };
> +    phpcbf = throw "phpcbf is included in phpcs, use phpcs instead."; # Added 2022-01-19

This is not top-level so `aliases.nix` will not work.
