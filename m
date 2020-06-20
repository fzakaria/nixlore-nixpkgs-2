From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GCC cross compilation
Date: Sat, 20 Jun 2020 01:39:29 +0000
Message-ID: <91089.rc443090564@nixpkgs.nixlore.dev>
In-Reply-To: <91089.rc443030301@nixpkgs.nixlore.dev>
References: <91089@nixpkgs.nixlore.dev> <91089.rc443030301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91089#discussion_r443090564
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -88,7 +88,7 @@ stdenv.mkDerivation ({
>  
>    inherit patches;
>  
> -  outputs = [ "out" "man" "info" ] ++ stdenv.lib.optional (!langJit) "lib";
> +  outputs = [ "out" "man" "info" ] ++ stdenv.lib.optional (!langJit && targetPlatform == hostPlatform) "lib";

I’m not questioning that. This is just what breaks it right now.
