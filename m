From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jellyfin-mpv-shim: 1.7.1 -> 1.10.1, enable desktop mode
Date: Wed, 10 Mar 2021 19:19:10 +0000
Message-ID: <115767.rc591802216@nixpkgs.nixlore.dev>
In-Reply-To: <115767.patch.c9bde8e5f747@nixpkgs.nixlore.dev>
References: <115767@nixpkgs.nixlore.dev> <115767.patch.c9bde8e5f747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115767#discussion_r591802216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -34,24 +73,22 @@ buildPythonApplication rec {
>    '';
>  
>    postPatch = ''
> -    # link the default shader pack
> -    ln -s ${shaderPack} jellyfin_mpv_shim/default_shader_pack
> +    sed -i 's~"check_updates":\s*True,~"check_updates": False,~' jellyfin_mpv_shim/conf.py
> +    sed -i 's~"notify_updates":\s*True,~"notify_updates": False,~' jellyfin_mpv_shim/conf.py

Please use substituteInPlace
