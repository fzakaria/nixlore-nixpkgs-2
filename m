From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Sat, 09 Jan 2021 00:49:41 +0000
Message-ID: <106052.rc554263852@nixpkgs.nixlore.dev>
In-Reply-To: <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r554263852
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, libX11
> +, pcsclite
> +}:
> +let
> +  tlclient-desktop = fetchurl {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/tlclient.desktop?h=tlclient";
> +      sha256 = "1219pqcbzh38ffxlz26pmn2yq6d2r3s0bjn6yaz319gnl9zl39ya";
> +  };

I would prefer that you use `mkDesktopItem` instead and created a proper desktop item for NixOS. Using `copyDesktopItems` can also help adding the desktop item to your derivation without copying the generated desktop file manually. See here for details: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/X11/opentabletdriver/default.nix

If you're going to use like this, at least pin to a commit so we avoid breakage if the desktop file in Arch changes: https://aur.archlinux.org/cgit/aur.git/plain/tlclient.desktop?h=tlclient&id=fd126edd54a012caa8c9ce47ab8d7fb25e982e74
