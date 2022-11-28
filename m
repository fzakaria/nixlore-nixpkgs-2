From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix background launch in desktop file
Date: Mon, 28 Nov 2022 12:31:02 +0000
Message-ID: <203421.rc1033484777@nixpkgs.nixlore.dev>
In-Reply-To: <203421.patch.ca3bf6506aa4@nixpkgs.nixlore.dev>
References: <203421@nixpkgs.nixlore.dev> <203421.patch.ca3bf6506aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203421#discussion_r1033484777
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -114,7 +114,10 @@ stdenv.mkDerivation rec {
>  
>      # Fix the desktop link
>      substituteInPlace $out/share/applications/signal-desktop.desktop \
> -      --replace /opt/Signal/signal-desktop $out/bin/signal-desktop
> +      --replace /opt/Signal/signal-desktop "$out/bin/signal-desktop --start-in-tray"
> +    # Fix end of command - redirect stdout
> +    substituteInPlace $out/share/applications/signal-desktop.desktop \
> +      --replace "%U" "> /tmp/signal-desktop.log %U"

This looks like a security vulnerability actually. Signal-desktop should not do this as every process can write to `/tmp/` and replace it with a symlink to something else.
