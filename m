From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmp: fix cross compile
Date: Mon, 31 Oct 2022 11:15:01 +0000
Message-ID: <197674.rc1009298344@nixpkgs.nixlore.dev>
In-Reply-To: <197674.patch.4b07aeae1681@nixpkgs.nixlore.dev>
References: <197674@nixpkgs.nixlore.dev> <197674.patch.4b07aeae1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197674#discussion_r1009298344
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/openmp/default.nix b/pkgs/development/compilers/llvm/10/openmp/default.nix
> @@ -15,7 +16,9 @@ stdenv.mkDerivation rec {
>    src = fetch pname "0i4bn84lkpm5w3qkpvwm5z6jdj8fynp7d3bcasa1xyq4is6757yi";
>  
>    nativeBuildInputs = [ cmake perl ];
> -  buildInputs = [ llvm ];
> +  buildInputs = [
> +    (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)

(Commenting only on this one particular instance, but obviously applies to all.)

When buildPlatform == hostPlatform is there a meaningful difference between llvm and targetLlvm? In other words, could we always use targetLlvm here?

If this is done only to avoid rebuilds, I'd personally prefer rebuilds to long term code complexity / "technical debt".
