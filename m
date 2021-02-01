From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 01 Feb 2021 18:39:27 +0000
Message-ID: <108414.rc568052738@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.74463a402769@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.74463a402769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568052738
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +      inherit (e.shell_version_map.${shell-version}) version sha256;
> +    }) (builtins.filter
> +      (e: (builtins.hasAttr shell-version e."shell_version_map"))
> +      extensions-index));
> +  # Map a list of derivations to an attribute set with their pname as key
> +  derivationsToAttrset = derivations:
> +    (builtins.listToAttrs (builtins.map (e: {
> +      name = e.pname;

Use `lib.nameValuePair` instead. It basically is defined as `nameValuePair = name: value: { inherit name; value; }` and makes this 4 line expression a simple 1-line statement.
