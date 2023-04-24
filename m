From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.13.0 -> 1.14.0
Date: Mon, 24 Apr 2023 20:51:43 +0000
Message-ID: <228011.rc1175770642@nixpkgs.nixlore.dev>
In-Reply-To: <228011.rc1175765696@nixpkgs.nixlore.dev>
References: <228011@nixpkgs.nixlore.dev> <228011.rc1175765696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228011#discussion_r1175770642
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -240,7 +251,8 @@ python.pkgs.buildPythonApplication rec {
>    ]
>    ++ redis.optional-dependencies.hiredis
>    ++ twisted.optional-dependencies.tls
> -  ++ uvicorn.optional-dependencies.standard;
> +  ++ uvicorn.optional-dependencies.standard
> +  ++ lib.optional stdenv.hostPlatform.isx86 zxing_cpp; # Upstream only has this for x86 systems

[The docs](https://docs.paperless-ngx.com/configuration/) only state

> `PAPERLESS_CONSUMER_BARCODE_SCANNER=<string>`
> [...]
> zxing is not available on all platforms

But when you have tested it (I sadly don't have any arm aarch hosts yet, so I wasn't able to test it) we can also include it for every system.
