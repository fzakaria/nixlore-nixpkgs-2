From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file-roller: fixed fatal error occuring when extracting zip files
Date: Wed, 28 Apr 2021 09:10:55 +0000
Message-ID: <120934.rc621975396@nixpkgs.nixlore.dev>
In-Reply-To: <120934.rc621629623@nixpkgs.nixlore.dev>
References: <120934@nixpkgs.nixlore.dev> <120934.rc621629623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120934#discussion_r621975396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/file-roller/default.nix b/pkgs/desktops/gnome-3/apps/file-roller/default.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
>      patchShebangs data/set-mime-type-entry.py
>    '';
>  
> +  postFixup = ''
> +    wrapProgram "$out/bin/file-roller" \

Looks like cpio is not necessary here if we use the patch I accidentally pushed https://gitlab.gnome.org/GNOME/file-roller/-/commit/af27465a3ef07622e89890ef4b1aacbb754b6fb9
