From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Sat, 09 Jan 2021 00:54:09 +0000
Message-ID: <106052.rc554264657@nixpkgs.nixlore.dev>
In-Reply-To: <106052.rc554263852@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.rc554263852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r554264657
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

BTW, checking the desktop file, `Exec=/usr/bin/tlclient` wouldn't work in NixOS I think since this is not a valid path to the binary. Also there is a `Version=4.10.0` that needs to be bumped at every upgrade (so it is wrong right now), but either way I think this information about version is irrelevant.

So my recommendation is to really use `mkDesktopItem`.
