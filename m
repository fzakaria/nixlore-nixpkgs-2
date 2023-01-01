From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio: fix crash when creating user color palette via importing a JPEG image
Date: Sun, 01 Jan 2023 17:55:22 +0000
Message-ID: <201847.rc1059780255@nixpkgs.nixlore.dev>
In-Reply-To: <201847.patch.8c076b055c1a@nixpkgs.nixlore.dev>
References: <201847@nixpkgs.nixlore.dev> <201847.patch.8c076b055c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201847#discussion_r1059780255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
> @@ -23,8 +41,30 @@ stdenv.mkDerivation rec {
>    dontBuild = true;
>    dontWrapGApps = true; # we only want $gappsWrapperArgs here
>  
> +  # libjpeg8 is required for converting jpeg's to colour palettes
> +  libjpegWith8Compatibility = libjpeg.override { enableJpeg8 = true; };

Please move this to top-level
