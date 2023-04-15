From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:35:53 +0000
Message-ID: <226218.rc1167440219@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167371372@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167371372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167440219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -19,25 +87,44 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-gfs5cdwUUwSBWwJJSaxrQGWJvLkI27RMlk5QvDALEDg=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config autoconf wrapGAppsHook ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoconf
> +  ] ++ addIfHas "mlconfig" toolsChoices [

> I'd prefer individual boolean flags rather than list flags. Lists don't compose very well with overrides.

Composing overrides indeed that would have been ideal, but these lists are not that long, and users using them should anyway read the source code, and choose the list they want to be compiled.

> Something tells me this is not the best way to do this. It looks like searching a hash table.

I'm open to suggestions. Unless you'd both insist that it's better to use boolean flags.
