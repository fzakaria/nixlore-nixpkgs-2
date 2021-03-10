From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 10 Mar 2021 23:37:51 +0000
Message-ID: <108414.rc591956870@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc591948490@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc591948490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591956870
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
> @@ -0,0 +1,43 @@
> [...]
> +      description = builtins.head (lib.splitString "\n" description);
> +      longDescription = description;
> +      homepage = link;
> +      license = lib.licenses.gpl2Plus; # https://wiki.gnome.org/Projects/GnomeShell/Extensions/Review#Licensing
> +      extensionUuid = uuid; # Store the extension's UUID, because we might need it at some places
> +      maintainers = with lib.maintainers; [ piegames ];
> +    };
> +    # You don't need a remote machine for unzipping a bit of JavaScript

I thought it was good practice to reduce overhead by making trivial builds run locally. But I can change it back.
