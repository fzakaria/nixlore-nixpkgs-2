From: "arthurl" <arthurl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Tue, 30 Nov 2021 20:21:37 +0000
Message-ID: <147408.rc759630823@nixpkgs.nixlore.dev>
In-Reply-To: <147408.rc759510762@nixpkgs.nixlore.dev>
References: <147408@nixpkgs.nixlore.dev> <147408.rc759510762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147408#discussion_r759630823
X-GitHub-Login: arthurl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/lms/default.nix b/pkgs/servers/misc/lms/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # Docs not needed
> +    doxygen = null;
> +    # Graphics libraries not needed
> +    glew = null; libharu = null; pango = null; graphicsmagick = null;
> +    # LMS uses only sqlite
> +    firebird = null; libmysqlclient = null; postgresql = null;
> +    # Qt not used
> +    qt48Full = null;

I'm not sure what better way there is. 1) The wt derivation (in `development/libraries/wt/default.nix`) does not provide a nicer mechanism to remove components and 2) I'm don't think that the wt derivation should be expanded, given that wt simply does not build the [optional components](https://www.webtoolkit.eu/wt/doc/reference/html/InstallationUnix.html) if it doesn't find the required dependencies, and that cutting out optional dependencies is likely only useful on a system that isn't served by a binary cache (e.g. armv7l, on which those dependencies are broken half the time). Having the caller pass in null seems like a robust and minimal way to include or drop those optional portions.

Or, are you against providing the "useMinimalWt" option at all? I'm happy to remove that and keep it in my overlays; I included it because I thought others might find it useful.
