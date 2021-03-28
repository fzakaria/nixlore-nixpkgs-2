From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Sun, 28 Mar 2021 21:26:16 +0000
Message-ID: <117895.rc602934780@nixpkgs.nixlore.dev>
In-Reply-To: <117895.patch.f81b3cd9b59a@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.patch.f81b3cd9b59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r602934780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -12,7 +13,16 @@ stdenv.mkDerivation rec {
> [...]
> +    rm -fr ./modules/oniguruma
> +  '' + lib.optionalString (!onigurumaSupport) ''
> +    sed -e '/modules\/oniguruma/d' -i Makefile.am
> +    sed -e 's,tests/onigtest,,' -i Makefile.am
> +  '';
> +
> +  buildInputs = lib.optional onigurumaSupport [ oniguruma ];
> +  nativeBuildInputs = lib.optional (!onigurumaSupport) [ autoreconfHook ];

```suggestion
  nativeBuildInputs = lib.optionals (!onigurumaSupport) [ autoreconfHook ];
```
