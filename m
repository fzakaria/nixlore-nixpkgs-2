From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprland: init at 0.6.0beta
Date: Sun, 26 Jun 2022 17:14:14 +0000
Message-ID: <169960.rc906847976@nixpkgs.nixlore.dev>
In-Reply-To: <169960.patch.4979af055282@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev> <169960.patch.4979af055282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960#discussion_r906847976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    xcbutilwm
> +  ];
> +
> +  # build with system wlroots
> +  postPatch = ''
> +    sed -Ei 's/"\.\.\/wlroots\/include\/([a-zA-Z0-9./_-]+)"/<\1>/g' src/includes.hpp
> +
> +    make protocols

This should be done in some configure or build phase. I am not sure which is more correct but doing it in patchPhase is not the correct place.
