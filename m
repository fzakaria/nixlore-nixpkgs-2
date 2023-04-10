From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 10 Apr 2023 08:52:16 +0000
Message-ID: <225401.rc1161556519@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161556519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,94 @@
> [...]
> +          config = {
> +            autoloader-suffix = "${builtins.replaceStrings ["-"] [""] pname}";
> +          };
> +        };
> +      in
> +        writeTextDir "/config.json" (builtins.toJSON content);
> +
> +      composerLockFile = if true == builtins.pathExists "${src}/composer.lock"

This requires building `src` before the expression can evaluate (also called [IFD](https://fzakaria.com/2020/10/21/nix-parallelism-import-from-derivation.html)). That is not allowed on Hydra.
