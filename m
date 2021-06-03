From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: add desktop entry
Date: Thu, 03 Jun 2021 14:30:34 +0000
Message-ID: <125506.rc644844289@nixpkgs.nixlore.dev>
In-Reply-To: <125506.patch.6db4bb17e7c2@nixpkgs.nixlore.dev>
References: <125506@nixpkgs.nixlore.dev> <125506.patch.6db4bb17e7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125506#discussion_r644844289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helvum/default.nix b/pkgs/applications/audio/helvum/default.nix
> @@ -28,6 +29,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    desktopName = "Helvum";
> +    genericName = "Helvum";
> +    categories = "AudioVideo;";
> +  };
> +
> +  postInstall = ''
> +    mkdir -p $out/share
> +    ln -s "${desktopItem}/share/applications" $out/share

Please use copyDesktopItems.
