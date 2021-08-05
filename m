From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Thu, 05 Aug 2021 13:11:42 +0000
Message-ID: <132395.rc683438403@nixpkgs.nixlore.dev>
In-Reply-To: <132395.rc682611530@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev> <132395.rc682611530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#discussion_r683438403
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

I went a different route now by just replacing the `/opt/Hyper/hyper` hardcoded Exec path in the hyper.desktop file by `hyper`. What do you think about this solution?
