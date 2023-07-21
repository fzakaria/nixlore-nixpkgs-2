From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update slither-analyzier & crytic-compiler & echidna
Date: Fri, 21 Jul 2023 07:29:26 +0000
Message-ID: <230067.rc1270320924@nixpkgs.nixlore.dev>
In-Reply-To: <230067.rc1265863219@nixpkgs.nixlore.dev>
References: <230067@nixpkgs.nixlore.dev> <230067.rc1265863219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230067#discussion_r1270320924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -18,27 +19,31 @@ buildPythonPackage rec {
> [...]
>    ];
>  
>    # Test require network access
>    doCheck = false;
>  
> +  # required for import check to work
> +  # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
> +  env.HOME = "/tmp";

There should be something like preDist, too but yeah, not so important and also slightly annoying that upstream is doing more than just importing when importing
