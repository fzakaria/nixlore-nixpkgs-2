From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairomm_1_16: fix darwin build
Date: Fri, 14 May 2021 19:57:52 +0000
Message-ID: <123020.rc632764961@nixpkgs.nixlore.dev>
In-Reply-To: <123020.patch.0d7008561171@nixpkgs.nixlore.dev>
References: <123020@nixpkgs.nixlore.dev> <123020.patch.0d7008561171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123020#discussion_r632764961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairomm/1.16.nix b/pkgs/development/libraries/cairomm/1.16.nix
> @@ -30,7 +31,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      boost # for tests
>      fontconfig
> -  ];
> +  ]
> +    ++ lib.optional stdenv.isDarwin ApplicationServices;

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    ApplicationServices
  ];
```
