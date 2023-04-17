From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:27:49 +0000
Message-ID: <226218.rc1168608808@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168608808
X-GitHub-Login: Atemu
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

Nit: I feel like this pattern should be extracted. Something like

```suggestion
  ] ++ lib.optionals (featureEnabled "xcore") [
```

would read nicely.

    featureEnabled = feature: enableFeatures.${feature} or false;
