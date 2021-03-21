From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME 40 fixups
Date: Sun, 21 Mar 2021 12:59:56 +0000
Message-ID: <117115.rc598276181@nixpkgs.nixlore.dev>
In-Reply-To: <117115.patch.87375ea45937@nixpkgs.nixlore.dev>
References: <117115@nixpkgs.nixlore.dev> <117115.patch.87375ea45937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117115#discussion_r598276181
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -18,11 +21,11 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkg-config gobject-introspection ];
> -  buildInputs = [ udev glib ];
> +  nativeBuildInputs = [ pkg-config gobject-introspection meson ninja ];
> +  buildInputs = [ udev glib vala ];
>  
>    # There's a dependency cycle with umockdev and the tests fail to LD_PRELOAD anyway.
> -  configureFlags = [ "--disable-umockdev" ];
> +  mesonFlags = [ "-Dtests=disabled" ];

While at it, we can switch to the cleaner one dep/flag per line.

```suggestion
  mesonFlags = [
    # There's a dependency cycle with umockdev and the tests fail to LD_PRELOAD anyway.
    "-Dtests=disabled"
  ];
```
