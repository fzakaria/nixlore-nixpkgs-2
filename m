From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.duckduckgo-search: 2.8.5 -> 3.8.5
Date: Tue, 15 Aug 2023 07:38:15 +0000
Message-ID: <248955.rc1294283601@nixpkgs.nixlore.dev>
In-Reply-To: <248955.patch.8af152f19723@nixpkgs.nixlore.dev>
References: <248955@nixpkgs.nixlore.dev> <248955.patch.8af152f19723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248955#discussion_r1294283601
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
> @@ -2,28 +2,38 @@
> [...]
> +    aiofiles
>      click
> +    h2
> +    httpx
> +    lxml
> +    requests
> +    socksio
>    ];

```suggestion
    httpx
    lxml
  ] ++ httpx.optional-dependencies.https2
    ++ httpx.optional-dependencies.socks
    ++ httpx.optional-dependencies.brotli;
```
Would you please add dependencies with using `optional-dependencies`?
