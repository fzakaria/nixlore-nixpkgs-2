From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Mon, 11 Jul 2022 20:14:32 +0000
Message-ID: <177579.rc918312388@nixpkgs.nixlore.dev>
In-Reply-To: <177579.rc918181306@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.rc918181306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r918312388
X-GitHub-Login: Mindavi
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

autoPatchElfHook only operates on this derivation right? I'd expect those deps in nativeBuildInputs should be enough if they're all patched into the RPATH
