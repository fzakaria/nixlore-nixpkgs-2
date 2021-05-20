From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Thu, 20 May 2021 18:38:57 +0000
Message-ID: <119657.rc636367875@nixpkgs.nixlore.dev>
In-Reply-To: <119657.patch.657e924ad853@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev> <119657.patch.657e924ad853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#discussion_r636367875
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -415,7 +416,24 @@ let
> [...]
> +        faketime "2000-01-01 00:00:00" mmd -i "$out" "::/$d"
> +      done
> +
> +      for d in $(find boot -type d | sort); do
> +        faketime "2000-01-01 00:00:00" mmd -i "$out" "::/$d"
> +      done
> +
> +      for f in $(find EFI -type f | sort); do

Same here: `$(find EFI boot -type f | sort)`
