From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deepin/dde}-kwin: init
Date: Fri, 28 Apr 2023 08:18:11 +0000
Message-ID: <215075.rc1180082323@nixpkgs.nixlore.dev>
In-Reply-To: <215075.patch.952dceb87b2e@nixpkgs.nixlore.dev>
References: <215075@nixpkgs.nixlore.dev> <215075.patch.952dceb87b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215075#discussion_r1180082323
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-kwin/default.nix b/pkgs/desktops/deepin/core/dde-kwin/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "/usr/include/KWaylandServer" "${kwayland.dev}/include/KWaylandServer"
> +    substituteInPlace deepin-wm-dbus/deepinwmfaker.cpp \
> +      --replace "/usr/lib/deepin-daemon" "/run/current-system/sw/lib/deepin-daemon" \
> +      --replace "/usr/share/backgrounds" "/run/current-system/sw/share/backgrounds" \
> +      --replace "/usr/share/wallpapers" "/run/current-system/sw/share/wallpapers"

Still not happy with this part, but we don't have better alternatives now anyway.
