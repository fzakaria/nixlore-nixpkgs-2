From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Thu, 28 Apr 2022 19:03:00 +0000
Message-ID: <168149.rc861226264@nixpkgs.nixlore.dev>
In-Reply-To: <168149.patch.81b77fd3847a@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev> <168149.patch.81b77fd3847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#discussion_r861226264
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  version = "4.11.1";
> +   sha256 = "sha256-Rhoa4ny86dwB3e86/1W30AlDGRUDYjK8RusquKF5Izg=";
> +
> +  buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
> +  internalDeps = lib.optionals (lib.versionOlder php.version "7.4") [ php.extensions.hash ];
> +
> +  doCheck = true;

Not sure it's worth to... run the tests if it skips... all of them? Was this the thing that was "fixed" from upstream? Just ignore running them all?

```
=====================================================================
TEST RESULT SUMMARY
---------------------------------------------------------------------
Exts skipped    :    0
Exts tested     :   12
---------------------------------------------------------------------

Number of tests : 1204                 0
Tests skipped   : 1204 (100.0%) --------
Tests warned    :    0 (  0.0%) (  0.0%)
Tests failed    :    0 (  0.0%) (  0.0%)
Tests passed    :    0 (  0.0%) (  0.0%)
---------------------------------------------------------------------
Time taken      :   17 seconds
=====================================================================
```
