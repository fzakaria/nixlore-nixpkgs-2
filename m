From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaformatter: fix for darwin apple silicon
Date: Mon, 06 Dec 2021 20:21:32 +0000
Message-ID: <148772.rc763360657@nixpkgs.nixlore.dev>
In-Reply-To: <148772.rc762743960@nixpkgs.nixlore.dev>
References: <148772@nixpkgs.nixlore.dev> <148772.rc762743960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148772#discussion_r763360657
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14870,7 +14870,7 @@ with pkgs;
>    lttv = callPackage ../development/tools/misc/lttv { };
>  
>    luaformatter = callPackage ../development/tools/luaformatter
> -    (lib.optionalAttrs stdenv.isDarwin {
> +    (lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {

We have split the behaviour between x64_64 and aarch64 darwin. For unknown reason the aarch64 needs to be compiled with the default stdenv and x86_64 with clang9 stdenv. The current proposal should fit perfectly.
