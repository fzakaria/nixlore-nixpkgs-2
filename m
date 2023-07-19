From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.6.0 -> 0.11.0
Date: Wed, 19 Jul 2023 08:07:01 +0000
Message-ID: <244122.rc1267704858@nixpkgs.nixlore.dev>
In-Reply-To: <244122.patch.2b1d01d4553e@nixpkgs.nixlore.dev>
References: <244122@nixpkgs.nixlore.dev> <244122.patch.2b1d01d4553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244122#discussion_r1267704858
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -35,12 +34,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>      openssl
>    ]
>    ++ lib.optional stdenv.isDarwin SystemConfiguration;
>  
> -  nativeCheckInputs = [ git ];
> +  cargoTestFlags = [
> +    "-- --skip=utils::test_is_inside_git_work_tree"
> +  ];

```suggestion
  checkFlags = [
    "--skip=utils::test_is_inside_git_work_tree"
  ];
```
