From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: build for aarch64-darwin
Date: Tue, 17 May 2022 23:13:02 +0000
Message-ID: <173427.rc875339527@nixpkgs.nixlore.dev>
In-Reply-To: <173427.patch.335132c1428d@nixpkgs.nixlore.dev>
References: <173427@nixpkgs.nixlore.dev> <173427.patch.335132c1428d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173427#discussion_r875339527
X-GitHub-Login: Artturin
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

Please integrate this in to the previous logic and use stdenv.isX
