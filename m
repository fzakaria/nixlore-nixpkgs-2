From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write_stylus: refactor (sha256)
Date: Sun, 23 Aug 2020 18:41:33 +0000
Message-ID: <96029.rc475251492@nixpkgs.nixlore.dev>
In-Reply-To: <96029.patch.4bca06b003c1@nixpkgs.nixlore.dev>
References: <96029@nixpkgs.nixlore.dev> <96029.patch.4bca06b003c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96029#discussion_r475251492
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -36,8 +29,11 @@ mkDerivation rec {
>      # symlink the binary to bin/
>      ln -s $out/Write/Write $out/bin/Write
>  
> +    # Create desktop item
>      mkdir -p $out/share/applications
>      ln -s ${desktopItem}/share/applications/* $out/share/applications/
> +    mkdir -p $out/share/icons
> +    ln -s $out/Write/Write144x144.png $out/share/icons/write.png

Thanks for making the changes! I am a bit worried that `write.png` is very generic and may clash with another package when installed into a profile. Perps you could change this to something like `write_stylus.png`? The changes look good otherwise.
