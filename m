From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 11 Mar 2021 02:17:50 +0000
Message-ID: <108414.rc592018398@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc591948490@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc591948490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r592018398
X-GitHub-Login: maralorn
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

I think preferLocalBuild only makes sense for packages where we expect normal users to have a cache miss, right?
Anyways I guess it only makes really sense for "leaves" in the derivation, right? Otherwise you need to upload it to a build server again, when you build the next dependency?
I’m unsure. @andir your concern is about the situation where you use a remote host (who already has this package build) as a remote builder but not as substituter right? Because as far as I understand packages with preferLocalBuild will still be substituted.
I think in the end it just doesn‘t matter much because users will get this cached from hydra …
