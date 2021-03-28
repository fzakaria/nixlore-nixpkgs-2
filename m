From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Sun, 28 Mar 2021 18:02:39 +0000
Message-ID: <117895.rc602910702@nixpkgs.nixlore.dev>
In-Reply-To: <117895.rc602910044@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.rc602910044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r602910702
X-GitHub-Login: KAction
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

Well, I can use configure flags on top of this for extra clarity, but this is essential anyway:
If oniguramaSupport = false, onigurma must not be in builtInputs and autoreconfHooks is needed.
