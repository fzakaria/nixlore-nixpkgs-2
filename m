From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 17:09:39 +0000
Message-ID: <126411.rc734712906@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.d22ee625611d@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.d22ee625611d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734712906
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -22,7 +27,14 @@ stdenv.mkDerivation rec {
>    };
>  
>    # FreeImage needs this patch
> -  patches = [ ./headers.patch ];
> +  patches = [
> +    ./headers.patch
> +    ./rename-version.patch

I think we could do with a comment explaining why it needs to be renamed.
