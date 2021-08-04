From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Wed, 04 Aug 2021 12:23:14 +0000
Message-ID: <132395.rc682564148@nixpkgs.nixlore.dev>
In-Reply-To: <132395.rc681818085@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev> <132395.rc681818085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#discussion_r682564148
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -1,36 +1,58 @@
> [...]
>      mv opt "$out/"
>      ln -s "$out/opt/Hyper/hyper" "$out/bin/hyper"
>      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Hyper:\$ORIGIN" "$out/opt/Hyper/hyper"
>      mv usr/* "$out/"
> +    copyDesktopItems ${desktopItem}/share/applications/* $out/share/applications/
>    '';
> +
> +  desktopItems = [ desktopItem ];

 I inlined the desktopItem now, but did not store it in a singleton list now, as I copy the desktopItem manually in the installPhase (otherwise we will be left with the defective .desktop file from the deb package.)
