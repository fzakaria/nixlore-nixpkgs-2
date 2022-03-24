From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.3 -> 0.4.1
Date: Thu, 24 Mar 2022 19:19:04 +0000
Message-ID: <165600.rc834647929@nixpkgs.nixlore.dev>
In-Reply-To: <165600.patch.b4a661a46740@nixpkgs.nixlore.dev>
References: <165600@nixpkgs.nixlore.dev> <165600.patch.b4a661a46740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165600#discussion_r834647929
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

I guess it will not work, just check `result/bin/mepo_dl.sh`, there is no `jq` in PATH. We need to wrap scripts with proper PATH.
