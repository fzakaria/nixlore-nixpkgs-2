From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Sat, 18 Feb 2023 01:38:10 +0000
Message-ID: <216737.rc1110475985@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1110475747@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1110475747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1110475985
X-GitHub-Login: ghost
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

I tried adding Mutter to the data dir search path (like https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/desktops/gnome/core/gnome-control-center/default.nix#L160-L161), but it does nothing.
