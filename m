From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Tue, 26 Jan 2021 22:44:55 +0000
Message-ID: <110663.rc564885843@nixpkgs.nixlore.dev>
In-Reply-To: <110663.patch.81b7b0be4f9d@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev> <110663.patch.81b7b0be4f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#discussion_r564885843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kak-lsp/default.nix b/pkgs/tools/misc/kak-lsp/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "0nka51szivwhlfkimjiyzj67nxh75m784c28ass6ihlfax631w9m";
> +    sha256 = "1wfv2fy5ga6kc51zka3pak0hq97csm2l11bz74w3n1hrf5q9nnf8";
>    };
>  
> -  cargoSha256 = "174qy50m9487vv151vm8q6sby79dq3gbqjbz6h4326jwsc9wwi8c";
> +  cargoSha256 = "0g67s6n45rxvv1q5s7x5ajh5n16p68bhlsrsjp46qamrraz63d68";
>  
>    buildInputs = lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

```suggestion
  buildInputs = lib.optional stdenv.isDarwin [ Security ];
```

Please add Security to inputs and inherit it from top level ``inherit (darwin.apple_sdk.frameworks) Security``.
