From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.baobab: use strictDeps
Date: Sun, 29 Aug 2021 09:08:42 +0000
Message-ID: <136058.rc697983320@nixpkgs.nixlore.dev>
In-Reply-To: <136058.rc697915127@nixpkgs.nixlore.dev>
References: <136058@nixpkgs.nixlore.dev> <136058.rc697915127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136058#discussion_r697983320
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/baobab/default.nix b/pkgs/desktops/gnome/core/baobab/default.nix
> @@ -26,24 +26,26 @@ stdenv.mkDerivation rec {
> [...]
> +  strictDeps = true;
> +
>    nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    glib
> +    itstool
> +    libhandy

It seems that compilation fails without `libhandy` here with:
```
error: Package `libhandy-1' not found in specified Vala API directories or GObject-Introspection GIR directories
```

I am still learning Nix/GNOME ecosystem so please consider my propositions as "weak".
