From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] unbound: remove references to compile-time dependencies in outputs
Date: Wed, 02 Jun 2021 10:46:20 +0000
Message-ID: <125304.rc643840639@nixpkgs.nixlore.dev>
In-Reply-To: <125304.patch.6edbb14e811f@nixpkgs.nixlore.dev>
References: <125304@nixpkgs.nixlore.dev> <125304.patch.6edbb14e811f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125304#discussion_r643840639
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -59,6 +59,13 @@ stdenv.mkDerivation rec {
>      "--with-libnghttp2=${libnghttp2.dev}"
>    ];
>  
> +  # Remove references to compile-time dependencies that are included in the configure flags
> +  postConfigure = let
> +    inherit (builtins) storeDir;
> +  in ''
> +    sed -E '/CONFCMDLINE/ s;${storeDir}/[a-z0-9]{32}-;${storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-;g' -i config.h

I should probably just use `nuke-refs` from the `nukeReferences` package here even though that has potential to backfire if there are other paths in there that must exist during runtime.
