From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termbook: fix build, install shell completions
Date: Sun, 14 May 2023 22:21:51 +0000
Message-ID: <231933.rc1193218107@nixpkgs.nixlore.dev>
In-Reply-To: <231933.patch.6a4caae7ebe8@nixpkgs.nixlore.dev>
References: <231933@nixpkgs.nixlore.dev> <231933.patch.6a4caae7ebe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231933#discussion_r1193218107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
> @@ -11,12 +19,37 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  buildInputs = [
> +    oniguruma
> +  ] ++ lib.optionals stdenv.isDarwin [
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> +  env = {
> +    RUSTONIG_SYSTEM_LIBONIG = true;

We can't set this var and the openssl no vendor for the rust wrapper?
