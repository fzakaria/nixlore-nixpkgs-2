From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 16:15:11 +0000
Message-ID: <226218.rc1168975989@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1168608808@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1168608808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168975989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -19,25 +79,42 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
> -    libX11
> +    gtk
> +    vte
> +  ] ++ lib.optionals (imagelibChoice == "gdk-pixbuf") [
>      gdk-pixbuf.dev
> -    cairo
> +  ] ++ lib.optionals (typeEnginesChoices.xcore or false) [

> would read nicely.
> 
> ```
> featureEnabled = feature: enableFeatures.${feature} or false;
> ```

Indeed it would be nice, but there are also the `enableGuis` and `enableTypeEngines` attribute sets.. I can create a function for it as well, and I can go one step further and add a `addIfHas` function as I had before, but @AndersonTorres [didn't like it](https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167371372).
