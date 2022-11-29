From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix background launch in desktop file
Date: Tue, 29 Nov 2022 17:24:44 +0000
Message-ID: <203421.rc1035050448@nixpkgs.nixlore.dev>
In-Reply-To: <203421.rc1033484777@nixpkgs.nixlore.dev>
References: <203421@nixpkgs.nixlore.dev> <203421.rc1033484777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203421#discussion_r1035050448
X-GitHub-Login: prtzl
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

Previously no such debug info was available. This could be an upgrade or a "feature", but I'm not familiar with a safer log file implementation. Current version would also overwrite the log file on each new launch instead of appending to or creating a new one.

Currently piping to `/dev/null` is a solution to an underlying problem, but we can add a comment for the future, when the problem is fixed on signal's side.
