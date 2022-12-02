From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: add desktop item
Date: Fri, 02 Dec 2022 01:35:53 +0000
Message-ID: <202246.rc1037711213@nixpkgs.nixlore.dev>
In-Reply-To: <202246.patch.64f6033a03c0@nixpkgs.nixlore.dev>
References: <202246@nixpkgs.nixlore.dev> <202246.patch.64f6033a03c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202246#discussion_r1037711213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -59,6 +63,14 @@ buildPythonApplication rec {
>        --replace "notify_updates: bool = True" "notify_updates: bool = False"
>    '';
>  
> +  # Install all the icons for the desktop item
> +  postInstall = ''
> +    for s in 16 32 48 64 128 256; do
> +      install -D $out/${python.sitePackages}/jellyfin_mpv_shim/integration/jellyfin-''${s}.png \
> +        $out/share/icons/hicolor/''${s}x''${s}/apps/${pname}.png

Why not symlink them?
