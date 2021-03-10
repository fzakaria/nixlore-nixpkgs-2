From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 10 Mar 2021 23:28:07 +0000
Message-ID: <108414.rc591952713@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.74463a402769@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.74463a402769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591952713
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  produceExtensions = shell-version:
> +    lib.trivial.pipe extensionsIndex [
> +      (builtins.filter
> +        # Does a given extension match our current shell version?
> +        (extension: (builtins.hasAttr shell-version extension."shell_version_map"))
> +      )
> +      (map
> +        # Take in an `extension` object from the JSON and transform it into the correct args to call `buildShellExtension`

Shouldn't each `map` block have its comment before the opening `(`?  Would help noticing that these are indeed different elements in the list and not chained map calls.
