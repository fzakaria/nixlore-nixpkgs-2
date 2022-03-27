From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dragon-drop: remove duplicate package
Date: Sun, 27 Mar 2022 11:02:06 +0000
Message-ID: <165932.rc835889398@nixpkgs.nixlore.dev>
In-Reply-To: <165932.patch.4ba10af21f35@nixpkgs.nixlore.dev>
References: <165932@nixpkgs.nixlore.dev> <165932.patch.4ba10af21f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165932#discussion_r835889398
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2982,9 +2982,7 @@ with pkgs;
>  
>    dpic = callPackage ../tools/graphics/dpic { };
>  
> -  dragon-drop = callPackage ../tools/X11/dragon-drop {
> -    gtk = gtk3;
> -  };
> +  dragon-drop = throw "'dragon-drop' has been renamed to/replaced by 'xdragon'"; # Converted to throw 2022-03-27;

Maybe put a `dragon-drop = xdragon; # Added 2022-03-27` line in `pkgs/top-level/aliases.nix` instead? We have [scripts](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/remove-old-aliases.py) to convert alias to throw.
