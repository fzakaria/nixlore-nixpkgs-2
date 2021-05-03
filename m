From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {dockbarx,xfce.xfce4-dockbarx-plugin}: update and fixes
Date: Mon, 03 May 2021 15:26:56 +0000
Message-ID: <121433.rc625166981@nixpkgs.nixlore.dev>
In-Reply-To: <121433.patch.b945329a0cc3@nixpkgs.nixlore.dev>
References: <121433@nixpkgs.nixlore.dev> <121433.patch.b945329a0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121433#discussion_r625166981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dockbarx/default.nix b/pkgs/applications/misc/dockbarx/default.nix
> @@ -1,40 +1,77 @@
> [...]
>      substituteInPlace dockbarx/dockbar.py                     --replace /usr/share/             $out/share/
>      substituteInPlace dockbarx/iconfactory.py                 --replace /usr/share/             $out/share/
>      substituteInPlace dockbarx/theme.py                       --replace /usr/share/             $out/share/
> -    substituteInPlace dockx_applets/battery_status.py         --replace /usr/share/             $out/share/
> -    substituteInPlace dockx_applets/namebar.py                --replace /usr/share/             $out/share/
> -    substituteInPlace dockx_applets/namebar_window_buttons.py --replace /usr/share/             $out/share/
> -    substituteInPlace dockx_applets/volume-control.py         --replace /usr/share/             $out/share/
> +    substituteInPlace mate_panel_applet/dockbarx_mate_applet  --replace /usr/share/             $out/share/

This could be deduplicated with ``for fileA fileB ...; do substitute...; done``
