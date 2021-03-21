From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Sun, 21 Mar 2021 23:58:55 +0000
Message-ID: <108414.rc598360220@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc598357290@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc598357290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r598360220
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
> @@ -0,0 +1,42 @@
> [...]
> +    version = builtins.toString version;
> +    src = fetchurl {
> +      url = "https://extensions.gnome.org/extension-data/${
> +          builtins.replaceStrings [ "@" ] [ "" ] uuid
> +        }.v${builtins.toString version}.shell-extension.zip";
> +      inherit sha256;
> +    };
> +    nativeBuildInputs = [ unzip ];

IIRC, the motivation for this was that I need the hash of the zipped tar ball, but I'm not sure anymore. I'll try it out.
