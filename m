From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 01 Feb 2021 18:33:02 +0000
Message-ID: <108414.rc568048691@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.74463a402769@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.74463a402769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568048691
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # Index of all scraped extensions (with supported versions)
> +  extensionsIndex = builtins.fromJSON (builtins.readFile ./extensions.json);
> +  # Filter the extensions index to the matching Gnome shell version.
> +  filterShellVersion = shell-version: extensions-index:
> +    (builtins.map (e: {
> +      inherit (e) uuid name description link pname;
> +      inherit (e.shell_version_map.${shell-version}) version sha256;
> +    }) (builtins.filter

You are nesting too many inline-defined operations here. I can read and understand it but we should optimize for readability.

Proposal:
Factor out the `(e: (builtins.hasAttr shell-version e."shell_version_map"))` part and put it in a let binding at the top of the function. Also give it a good name so we know what it does.
