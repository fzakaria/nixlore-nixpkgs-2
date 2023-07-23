From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: use upstream service file
Date: Sun, 23 Jul 2023 22:23:39 +0000
Message-ID: <242728.rc1271568015@nixpkgs.nixlore.dev>
In-Reply-To: <242728.rc1271116538@nixpkgs.nixlore.dev>
References: <242728@nixpkgs.nixlore.dev> <242728.rc1271116538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242728#discussion_r1271568015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -65,28 +68,17 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> -  nativeBuildInputs = [
> -    meson ninja pkg-config scdoc wrapGAppsHook
> -  ] ++ lib.optional withMediaPlayer gobject-introspection;
> +  nativeBuildInputs = [ meson ninja pkg-config scdoc wrapGAppsHook systemd ]

Yes, nativeBuildInputs is for programs running on the build machine and buildInputs is for the target machine. Runtime dependencies are detected by nix.
