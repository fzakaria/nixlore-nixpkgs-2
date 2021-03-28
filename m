From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Sun, 28 Mar 2021 19:44:23 +0000
Message-ID: <117895.rc602923085@nixpkgs.nixlore.dev>
In-Reply-To: <117895.rc602910044@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.rc602910044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r602923085
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -12,7 +13,17 @@ stdenv.mkDerivation rec {
> [...]
> +  '' + lib.optionalString (!onigurumaSupport) ''
> +    sed -e '/modules\/oniguruma/d' -i Makefile.am
> +    sed -e 's,tests/onigtest,,' -i Makefile.am
> +  '';
> +
> +  buildInputs = [ ]
> +    ++ lib.optional onigurumaSupport [ oniguruma ]
> +    ++ lib.optional (!onigurumaSupport) [ autoreconfHook ];

I tested this a bit, and indeed only adding `--with-oniguruma=no` and not adding it to the inputs isn't enough, the `onigtest` test is still built and it fails:

```
jq> PASS: tests/optionaltest
jq> PASS: tests/mantest
jq> PASS: tests/jqtest
jq> FAIL: tests/onigtest
jq> PASS: tests/shtest
jq> PASS: tests/utf8test
jq> PASS: tests/base64test
```

This should be reported upstream IMO, such a build configuration should not require altering `Makefile.am` like you do, in order to avoid this test.

Also, please note that in anycase `autoreconfHook` should be added to native build inputs.
