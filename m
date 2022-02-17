From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Thu, 17 Feb 2022 18:59:59 +0000
Message-ID: <160462.rc809372373@nixpkgs.nixlore.dev>
In-Reply-To: <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev> <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#discussion_r809372373
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -110,7 +111,9 @@ in stdenv.mkDerivation rec {
>  
>      # Symlink to bin
>      mkdir -p $out/bin
> -    ln -s $out/lib/Signal/signal-desktop $out/bin/signal-desktop
> +    # Add xdg-utils to PATH so as to open links
> +    makeWrapper $out/lib/Signal/signal-desktop $out/bin/signal-desktop \
> +      --prefix PATH : ${lib.makeBinPath [xdg-utils]}

This should be done via `gappsWrapperArgs` - otherwise we'll wrap it twice.
