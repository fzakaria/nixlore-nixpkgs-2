From: "0xquark" <0xquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: build for aarch64-darwin
Date: Wed, 18 May 2022 15:04:55 +0000
Message-ID: <173427.rc876015787@nixpkgs.nixlore.dev>
In-Reply-To: <173427.rc875339527@nixpkgs.nixlore.dev>
References: <173427@nixpkgs.nixlore.dev> <173427.rc875339527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173427#discussion_r876015787
X-GitHub-Login: 0xquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/default.nix b/pkgs/development/compilers/zulu/default.nix
> @@ -44,7 +49,7 @@ in stdenv.mkDerivation {
>  
>    pname = "zulu";
>  
> -  src = fetchurl {
> +  src = if builtins.currentSystem == "aarch64-darwin" then aarch64-darwin-src else fetchurl {

Done . Could you check it again
