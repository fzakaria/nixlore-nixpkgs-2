From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 03:20:11 +0000
Message-ID: <241741.rc1256849133@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.b4a3df9c7be2@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.b4a3df9c7be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1256849133
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waylock/default.nix b/pkgs/applications/misc/waylock/default.nix
> @@ -30,16 +31,9 @@ stdenv.mkDerivation rec {
>    ];
>  
>    dontConfigure = true;
> +  strictDeps = false;
>  
> -  preBuild = ''
> -    export HOME=$TMPDIR

As andrewrk said in https://github.com/NixOS/nixpkgs/pull/242153#discussion_r1256635587, use ZIG_GLOBAL_CACHE_DIR instead of HOME.
