From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.2 -> 1.14.3
Date: Mon, 01 Mar 2021 17:59:59 +0000
Message-ID: <114769.rc584931908@nixpkgs.nixlore.dev>
In-Reply-To: <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev> <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769#discussion_r584931908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
> @@ -1,25 +1,22 @@
> [...]
>  
> -  nativeBuildInputs = [ pkg-config autoreconfHook ];
> -  buildInputs = [ openssl db5 openssl util-linux
> -                  protobuf boost zlib miniupnpc libevent ]
> -                  ++ optionals withGui [ qt4 qrencode ];
> +  nativeBuildInputs = [ pkg-config autoreconfHook ] ++ optional withGui wrapQtAppsHook;
> +  buildInputs = [ openssl db5 openssl protobuf boost zlib miniupnpc libevent ]
> +                  ++ optionals withGui [ qtbase qrencode ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook ]
    ++ optional withGui wrapQtAppsHook;
  buildInputs = [ openssl db5 openssl protobuf boost zlib miniupnpc libevent ]
    ++ optionals withGui [ qtbase qrencode ];
```
