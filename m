From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.3 -> 0.4.1
Date: Fri, 25 Mar 2022 23:03:24 +0000
Message-ID: <165600.rc835659419@nixpkgs.nixlore.dev>
In-Reply-To: <165600.rc834647929@nixpkgs.nixlore.dev>
References: <165600@nixpkgs.nixlore.dev> <165600.rc834647929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165600#discussion_r835659419
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -8,22 +8,32 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ pkg-config zig ];
>  
> -  buildInputs = [ curl SDL2 SDL2_gfx SDL2_image SDL2_ttf ];
> +  buildInputs = [
> +    curl SDL2 SDL2_gfx SDL2_image SDL2_ttf # linked libraries
> +    jq ncurses inconsolata-nerdfont # scripts' dependencies

But if run something like `/nix/store/...-mepo-0.4.1/bin/mepo_dl.sh` without nix-shell or nix-env, `jq` will not be available.
