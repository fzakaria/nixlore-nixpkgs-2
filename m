From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vistafonts: fix build
Date: Thu, 25 Mar 2021 19:46:11 +0000
Message-ID: <117604.rc601792317@nixpkgs.nixlore.dev>
In-Reply-To: <117604.rc601772296@nixpkgs.nixlore.dev>
References: <117604@nixpkgs.nixlore.dev> <117604.rc601772296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117604#discussion_r601792317
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vista-fonts/default.nix b/pkgs/data/fonts/vista-fonts/default.nix
> @@ -21,7 +29,9 @@ fetchzip {
>      done
>    '';
>  
> -  sha256 = "sha256-x7JSXS9Q1fzlJTVR+MAS3f2+cmo/H0s1qkY9FPjx2zI=";
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = "0cnvy7w18ga6m8sln7rzd9rbxzfx2b0ghl9m4pjzrmah5xfm5cn7";

It makes the hash depend only on the result, so it avoids unnecessary rebuilds. The package contains font files that won't change if the environment is updated. Other font packages, such as corefonts or cantarell-fonts also do this.
