From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: split getent into its own output
Date: Wed, 07 Jun 2023 23:07:46 +0000
Message-ID: <236458.rc1222267511@nixpkgs.nixlore.dev>
In-Reply-To: <236458.rc1222071971@nixpkgs.nixlore.dev>
References: <236458@nixpkgs.nixlore.dev> <236458.rc1222071971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236458#discussion_r1222267511
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -165,10 +165,18 @@ stdenv.mkDerivation ({
>      "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
>    ];
>  
> +  postInstall = (args.postInstall or "") + ''
> +    moveToOutput bin/getent $getent

An upside would be that we're less likely to break packages that use getent; a downside would be that if such packages exist, they should probably be using the `getent` package from toplevel since getting it from glibc is incorrect on multiple platforms.
