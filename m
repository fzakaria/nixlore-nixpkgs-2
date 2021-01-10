From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 4.33.0 -> 4.34.0
Date: Sun, 10 Jan 2021 11:38:10 +0000
Message-ID: <108805.rc554554316@nixpkgs.nixlore.dev>
In-Reply-To: <108805.rc554204307@nixpkgs.nixlore.dev>
References: <108805@nixpkgs.nixlore.dev> <108805.rc554204307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108805#discussion_r554554316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
> @@ -50,8 +50,8 @@ let
>      buildPhase = ''
>        runHook preBuild
>  
> -      go build -o v2ray v2ray.com/core/main
> -      go build -o v2ctl v2ray.com/core/infra/control/main
> +      go build -v -p $NIX_BUILD_CORES -o v2ray ./main

Please add it anyway explicitly to ldflags.

https://stackoverflow.com/questions/22267189/what-does-the-w-flag-mean-when-passed-in-via-the-ldflags-option-to-the-go-comman
