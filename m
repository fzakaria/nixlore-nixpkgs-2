From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Mon, 21 Nov 2022 01:38:05 +0000
Message-ID: <189091.rc1027409794@nixpkgs.nixlore.dev>
In-Reply-To: <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r1027409794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  girpathsPatch = (substituteAll {
> +    src = ./set-dirpaths.patch;
> +    gda_path = "${libgda}/lib/girepository-1.0";
> +    gsound_path = "${gsound}/lib/girepository-1.0";
> +  });
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname version;

Why not use those here directly, when we have `rec` attrset?
