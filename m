From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GCC cross compilation
Date: Fri, 19 Jun 2020 20:26:45 +0000
Message-ID: <91089.rc443030301@nixpkgs.nixlore.dev>
In-Reply-To: <91089.patch.8a80c00a9869@nixpkgs.nixlore.dev>
References: <91089@nixpkgs.nixlore.dev> <91089.patch.8a80c00a9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91089#discussion_r443030301
X-GitHub-Login: matthewbauer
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

we definitely want the lib output in cross so that our cross closures don't accidentally pull in the compiler
