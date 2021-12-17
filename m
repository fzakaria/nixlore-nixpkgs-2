From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Fri, 17 Dec 2021 07:59:04 +0000
Message-ID: <147557.rc771177670@nixpkgs.nixlore.dev>
In-Reply-To: <147557.rc770483577@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev> <147557.rc770483577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#discussion_r771177670
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2903,9 +2903,10 @@ with pkgs;
> [...]
>    };
> -  element-desktop-wayland = element-desktop.override {
> -    useWayland = true;
> -  };
> +  element-desktop-wayland = writeScript "element-desktop-wayland" ''
> +    #!/bin/sh
> +    NIXOS_OZONE=1 exec ${element-desktop}/bin/element-desktop "$@"
> +  '';

@SuperSandro2000 I could add a deprecation notice on stderr? And then we remove these in 22.05?
