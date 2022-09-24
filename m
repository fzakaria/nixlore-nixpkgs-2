From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Sat, 24 Sep 2022 21:16:31 +0000
Message-ID: <189091.rc979317747@nixpkgs.nixlore.dev>
In-Reply-To: <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r979317747
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  buildPhase =
> +    let
> +      dataDirPaths = lib.concatStringsSep ":" [
> +        "${gnome.gnome-shell}/share/gnome-shell"
> +        "${gnome.mutter}/lib/mutter-10"
> +        "${libgda}/share/gir-1.0"

This is also a standard path so I would expect it to be picked up from `buildInputs`.
