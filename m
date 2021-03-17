From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 17 Mar 2021 21:34:25 +0000
Message-ID: <108414.rc596398502@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.74463a402769@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.74463a402769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596398502
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +        && (isNull (builtins.getAttr extension.extensionUuid extensionRenames))
> +      )
> +    ))
> +    # Map all extensions to their pname
> +    (map (extension:
> +      let
> +        newName = if builtins.hasAttr extension.extensionUuid extensionRenames then
> +          (builtins.getAttr extension.extensionUuid extensionRenames)

Redundant parenthesis
