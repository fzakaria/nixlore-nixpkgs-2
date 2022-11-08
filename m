From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davix: fix on darwin
Date: Tue, 08 Nov 2022 08:45:57 +0000
Message-ID: <200159.rc1016301065@nixpkgs.nixlore.dev>
In-Reply-To: <200159.patch.92dbff970f10@nixpkgs.nixlore.dev>
References: <200159@nixpkgs.nixlore.dev> <200159.patch.92dbff970f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200159#discussion_r1016301065
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/davix/default.nix b/pkgs/tools/networking/davix/default.nix
> @@ -36,8 +33,10 @@ stdenv.mkDerivation rec {
>      openssl
>      libxml2
>      boost
> -    libuuid
> -  ] ++ lib.optional (defaultToLibcurl && !useEmbeddedLibcurl) curl
> +    curl
> +    Security
> +  ]

```suggestion
  ]
  ++ lib.optional stdenv.isDarwin Security
```
