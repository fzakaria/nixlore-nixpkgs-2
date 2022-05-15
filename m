From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_dmenu: 1.6.0 -> 2.1.0
Date: Sun, 15 May 2022 21:14:01 +0000
Message-ID: <157342.rc873227551@nixpkgs.nixlore.dev>
In-Reply-To: <157342.patch.1cd8006fdd9c@nixpkgs.nixlore.dev>
References: <157342@nixpkgs.nixlore.dev> <157342.patch.1cd8006fdd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157342#discussion_r873227551
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/dmenu/default.nix b/pkgs/tools/networking/networkmanager/dmenu/default.nix
> @@ -4,22 +4,25 @@
> [...]
>  
>    installPhase = ''
> -    mkdir -p $out/bin
> +    mkdir -p $out/bin $out/share/applications
>      cp networkmanager_dmenu $out/bin/
> +    cp networkmanager_dmenu.desktop $out/share/applications
> +    cp README.md $out/share
> +    cp config.ini.example $out/share

These should probably go to a subdirectory like `doc/networkmanager_dmenu` to prevent conflicts.
