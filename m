From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file-roller: fixed fatal error occuring when extracting zip files
Date: Tue, 27 Apr 2021 21:50:05 +0000
Message-ID: <120934.rc621629149@nixpkgs.nixlore.dev>
In-Reply-To: <120934.patch.f3d8eacd9648@nixpkgs.nixlore.dev>
References: <120934@nixpkgs.nixlore.dev> <120934.patch.f3d8eacd9648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120934#discussion_r621629149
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
> +      --prefix PATH : ${lib.makeBinPath [ unzip ]}

How is cpio invoked? Won’t it be needed here as well?
