From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Wed, 29 Mar 2023 04:48:47 +0000
Message-ID: <216737.rc1151390186@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1110475747@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1110475747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1151390186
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

Assuming as said in https://github.com/NixOS/nixpkgs/commit/3acee13364ebb9bbfeff0478cc4a754955210790 we add this just for some GNOME specific desktop files removing this for Budgie sounds okay to me :thinking:
