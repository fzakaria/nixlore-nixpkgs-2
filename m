From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 14:04:37 +0000
Message-ID: <152733.rc777214713@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc777213267@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc777213267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777214713
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchurl {
> +    url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
> +  };
> +
> +  buildInputs = [
> +    gtk3
> +    wrapGAppsHook

See https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-gdk-pixbuf-loaders. TLDR: It is needed for SVG icons in the interface to render without librsvg being installed globally.
