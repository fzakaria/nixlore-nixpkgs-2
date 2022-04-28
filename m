From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Thu, 28 Apr 2022 19:08:13 +0000
Message-ID: <168149.rc861230003@nixpkgs.nixlore.dev>
In-Reply-To: <168149.patch.81b77fd3847a@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev> <168149.patch.81b77fd3847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#discussion_r861230003
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
> +  internalDeps = lib.optionals (lib.versionOlder php.version "7.4") [ php.extensions.hash ];
> +
> +  doCheck = true;
> +  checkTarget = "tests";
> +
> +  meta = with lib; {
> +    changelog = "https://pecl.php.net/package/openswoole/${version}";

Eval of this attribute currently results to: `"https://pecl.php.net/package/openswoole/22.05pre-git"` which is probably not desired.

The reason for this result is because `version` is never found from the package version because it's not a recursive attribute set or defined in a `let` block. The reason for it becoming that value is then because `lib.version` exists and the lib scope is inherited using `with lib;` for the `meta` attribute.

I see two paths to not make this a useless or bad value:
1. Put `version` as a `let version = version = "4.11.1"; in buildPecl { pname = "openswoole"; inherit version; ... ` and let the current line stay as it is.
2. Just drop this line because afaik its' not really used that much? Lots of packages is missing it.
