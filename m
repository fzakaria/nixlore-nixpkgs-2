From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Mon, 29 Mar 2021 08:26:37 +0000
Message-ID: <117895.rc603101416@nixpkgs.nixlore.dev>
In-Reply-To: <117895.rc602910044@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.rc602910044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r603101416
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

> Here is upstream PR: [stedolan/jq#2292](https://github.com/stedolan/jq/pull/2292)

Thanks for writing the patch @KAction . Perhaps now it'd be a good idea now to switch to `fetchFromGitHub`, use `fetchpatch` to apply your patch and still use `autoreconfHook`. This way, the next update will require removing the patch because it won't apply (hoping upstream will merge your PR). The `sed` commands we have currently may bit rot in the long future.
