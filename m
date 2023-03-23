From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't hardcode /nix/store (no rebuilds changes)
Date: Thu, 23 Mar 2023 18:34:41 +0000
Message-ID: <222766.rc1146659295@nixpkgs.nixlore.dev>
In-Reply-To: <222766@nixpkgs.nixlore.dev>
References: <222766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222766#discussion_r1146659295
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -35,8 +35,8 @@ gnustep.stdenv.mkDerivation rec {
>  
>    # Yes, this is ugly.
>    preFixup = ''
> -    cp -rlPa $out/nix/store/*/* $out
> -    rm -rf $out/nix/store
> +    cp -rlPa $out${builtins.storeDir}/*/* $out

Nor here, I will rather expect a fix of the package. (#210236 -> #222781)
