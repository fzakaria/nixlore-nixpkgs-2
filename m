From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Mon, 10 May 2021 22:45:15 +0000
Message-ID: <121536.rc629730030@nixpkgs.nixlore.dev>
In-Reply-To: <121536.patch.20fa39fea70a@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev> <121536.patch.20fa39fea70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#discussion_r629730030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rq/default.nix b/pkgs/development/tools/rq/default.nix
> @@ -11,6 +11,20 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  # This patch is required to prevent build errors with rust edition 2021.
> +  # See https://github.com/dflemstr/rq/pull/216.
> +  patches = [(fetchpatch {
> +    url = "https://github.com/dflemstr/rq/commit/87bca9abb2ee8da85bf165f1094d1e360dfe5a70.patch";
> +    sha256 = "FEc4wKdRajaNiQKxRwNbnarGcNdp4Mdj4ZrpbKGUTYc=";
> +  }) ];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://github.com/dflemstr/rq/commit/87bca9abb2ee8da85bf165f1094d1e360dfe5a70.patch";
      sha256 = "FEc4wKdRajaNiQKxRwNbnarGcNdp4Mdj4ZrpbKGUTYc=";
    })
  ];
```
