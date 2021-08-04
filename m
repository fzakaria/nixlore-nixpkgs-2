From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Wed, 04 Aug 2021 13:44:27 +0000
Message-ID: <132395.rc682629958@nixpkgs.nixlore.dev>
In-Reply-To: <132395.rc682611530@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev> <132395.rc682611530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#discussion_r682629958
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -1,36 +1,57 @@
> [...]
> +
>      ln -s "$out/opt/Hyper/hyper" "$out/bin/hyper"
>      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Hyper:\$ORIGIN" "$out/opt/Hyper/hyper"
> +
>      mv usr/* "$out/"
> +
> +    copyDesktopItems ${desktopItems}/share/applications/* $out/share/applications/
>    '';

Hi Sandro, 
I tried these changes locally, but without the explicit copyDesktopItem call, I did not get the proper updated hyper.desktop file but was left with the faulty one from the original deb package (where `Exec=/opt/Hyper/hyper %U`). 
Did your suggestions work on your local installation?
Best, 
Fabian
