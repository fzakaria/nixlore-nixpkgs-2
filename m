From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zine: add missing Darwin frameworks
Date: Sun, 21 Aug 2022 01:15:25 +0000
Message-ID: <187659.rc950767771@nixpkgs.nixlore.dev>
In-Reply-To: <187659.patch.04d288994ab7@nixpkgs.nixlore.dev>
References: <187659@nixpkgs.nixlore.dev> <187659.patch.04d288994ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187659#discussion_r950767771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zine/default.nix b/pkgs/applications/misc/zine/default.nix
> @@ -23,9 +25,8 @@ rustPlatform.buildRustPackage rec {
>    nativeBuildInputs = [
>      pkg-config
>    ];
> -  buildInputs = [
> -    openssl
> -  ];
> +
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];

```suggestion
  buildInputs = [ openssl ]
    ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
```
