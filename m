From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Sat, 18 Feb 2023 02:10:40 +0000
Message-ID: <216737.rc1110500576@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1110475747@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1110475747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1110500576
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/default.nix b/pkgs/desktops/budgie/budgie-control-center/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # Sound effects
> +      --prefix XDG_DATA_DIRS : "${budgie-desktop}/share"
> +    )

> `machine # #9  0x000000000049a093 cc_keyboard_item_load_from_gsettings (.budgie-control-center-wrapped + 0x9a093)`

Probably some settings schema is not installed, try to run `budgie-control-center` in a terminal and see what it says. Adding the corresponding package to buildInputs probably helps.
