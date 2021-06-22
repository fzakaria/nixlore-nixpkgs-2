From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: add options for optional dependencies
Date: Tue, 22 Jun 2021 08:01:59 +0000
Message-ID: <127604.rc655974489@nixpkgs.nixlore.dev>
In-Reply-To: <127604.patch.6e44a6772645@nixpkgs.nixlore.dev>
References: <127604@nixpkgs.nixlore.dev> <127604.patch.6e44a6772645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127604#discussion_r655974489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
> @@ -24,7 +32,13 @@ stdenv.mkDerivation rec {
>      libossp_uuid
>      zlib
>      openssl
> -  ];
> +  ] ++ lib.optional brotliSupport brotli
> +    ++ lib.optional c-aresSupport c-ares
> +    ++ lib.optional sqliteSupport sqlite

```suggestion
    brotli
    c-ares
  ] ++ lib.optional sqliteSupport sqlite
```
