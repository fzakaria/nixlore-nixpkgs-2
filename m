From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Mon, 11 Jul 2022 20:09:23 +0000
Message-ID: <177579.rc918308477@nixpkgs.nixlore.dev>
In-Reply-To: <177579.rc918181306@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.rc918181306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r918308477
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,55 +1,51 @@
> [...]
> -    throw "Platform not supported";
> +  src = fetchzip {
> +    url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-${version}/gnat-x86_64-linux-${version}.tar.gz";
> +    hash = "sha256-8fMBJp6igH+Md5jE4LMubDmC4GLt4A+bZG/Xcz2LAJQ=";
> +  };
>  
> -  dontStrip = 1;
> +  propagatedNativeBuildInputs = [

Its so that `autoPatchelfHook` could find all the dependencies it needs. If they aren't propagated, they won't be found.
