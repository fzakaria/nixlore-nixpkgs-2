From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash: fix android cross-compile
Date: Mon, 26 Sep 2022 16:26:02 +0000
Message-ID: <192630.rc980264493@nixpkgs.nixlore.dev>
In-Reply-To: <192630.patch.db31db7e84a0@nixpkgs.nixlore.dev>
References: <192630@nixpkgs.nixlore.dev> <192630.patch.db31db7e84a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192630#discussion_r980264493
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
> @@ -33,7 +33,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1alv68wplnfdm6mh39hm57060xgssb9vqca4yr1cyva0c342n0fc";
>    };
>  
> -  hardeningDisable = [ "format" ];
> +  hardeningDisable = [ "format" ]
> +  # bionic libc is super weird and has issues with fortify outside of its own libc, check this comment:
> +  # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593

I think it would be good to include `libc/include/sys/cdefs.h` and a line number from the github comment directly here. That allows one to find the underlying comment in bionic without github.
