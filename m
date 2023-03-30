From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Thu, 30 Mar 2023 00:41:32 +0000
Message-ID: <216737.rc1152621311@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1110475747@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1110475747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1152621311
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

I added a `gnomeShellSupport` parameter to `gnome-session`, it's working now :smile: 

![Captura desde 2023-03-29 21-36-44](https://user-images.githubusercontent.com/62166915/228698741-dbf57a24-7244-438a-bc11-b5923f1f95d8.png)
