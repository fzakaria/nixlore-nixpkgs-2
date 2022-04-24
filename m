From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.3 -> 0.4.1
Date: Sun, 24 Apr 2022 07:41:57 +0000
Message-ID: <165600.rc857082441@nixpkgs.nixlore.dev>
In-Reply-To: <165600.rc834647929@nixpkgs.nixlore.dev>
References: <165600@nixpkgs.nixlore.dev> <165600.rc834647929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165600#discussion_r857082441
X-GitHub-Login: McSinyx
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

Hmmm I think I should wrap scripts explicitly, and either way one has to add `/nix/store/...-mepo-0.4.1/bin` to PATH.
