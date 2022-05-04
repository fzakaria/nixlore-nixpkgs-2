From: "johanjanssens" <johanjanssens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Wed, 04 May 2022 12:29:49 +0000
Message-ID: <168149.rc864772250@nixpkgs.nixlore.dev>
In-Reply-To: <168149.rc861230003@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev> <168149.rc861230003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#discussion_r864772250
X-GitHub-Login: johanjanssens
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

Done as requested.
