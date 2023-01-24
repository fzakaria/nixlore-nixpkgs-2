From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwl: 0.3.1 -> 0.4
Date: Tue, 24 Jan 2023 19:50:39 +0000
Message-ID: <212462.rc1085846594@nixpkgs.nixlore.dev>
In-Reply-To: <212462.patch.04eb4cabdbbf@nixpkgs.nixlore.dev>
References: <212462@nixpkgs.nixlore.dev> <212462.patch.04eb4cabdbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212462#discussion_r1085846594
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -39,18 +39,18 @@ stdenv.mkDerivation rec {
> [...]
> -    xwayland
> +    xorg.xcbutilwm
>    ];
>  
>    # Allow users to set their own list of patches
>    patches = totalPatches;
>  
> -  # Last line of config.mk enables XWayland

This won't be fun if the file gets bigger and now `13-14` is in the middle. Can we:
```
cat <<EOF >config.mk
XWAYLAND = -DXWAYLAND
XLIBS = xcb xcb-icccm
EOF
```
Or something?
