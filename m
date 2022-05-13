From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix i686 build
Date: Fri, 13 May 2022 14:26:09 +0000
Message-ID: <172866.rc872461253@nixpkgs.nixlore.dev>
In-Reply-To: <172866.patch.6eb4f210a5b7@nixpkgs.nixlore.dev>
References: <172866@nixpkgs.nixlore.dev> <172866.patch.6eb4f210a5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172866#discussion_r872461253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
> @@ -12,14 +12,13 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [ ./build-shared.patch ] ++ (lib.optional stdenv.isAarch32
>      # https://github.com/nodejs/http-parser/pull/510
>      (fetchpatch {
>        url = "https://github.com/nodejs/http-parser/commit/4f15b7d510dc7c6361a26a7c6d2f7c3a17f8d878.patch";
>        sha256 = "sha256-rZZMJeow3V1fTnjadRaRa+xTq3pdhZn/eJ4xjxEDoU4=";
>      })
> -  ];
> +  );

```suggestion
  ];
```
