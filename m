From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lowdown: fix aarch64-darwin by removing deprecated sandbox
Date: Sun, 30 May 2021 23:54:49 +0000
Message-ID: <125004.rc642146485@nixpkgs.nixlore.dev>
In-Reply-To: <125004.rc642143667@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev> <125004.rc642143667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004#discussion_r642146485
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -24,12 +24,20 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # Fix lib extension so that fixDarwinDylibNames detects it
> -  postInstall = lib.optionalString stdenv.isDarwin ''
> +  postInstall = lib.optionalString (stdenv.isDarwin && !stdenv.isAarch64) ''

This probably isn't needed when I think about it.
aarch64 is different in few ways (like needs sigtool and calls launchd's not in x86 to name a few)
