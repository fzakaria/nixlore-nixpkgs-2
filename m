From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix cross compilation
Date: Wed, 07 Sep 2022 23:12:27 +0000
Message-ID: <190174.rc965372207@nixpkgs.nixlore.dev>
In-Reply-To: <190174.rc965286496@nixpkgs.nixlore.dev>
References: <190174@nixpkgs.nixlore.dev> <190174.rc965286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190174#discussion_r965372207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -61,6 +63,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      fribidi
> +    gobject-introspection

Even when removing this line it tries to find gir somewhere else:

``` 
vte-aarch64-unknown-linux-gnu> Found CMake: NO
vte-aarch64-unknown-linux-gnu> Run-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig)
vte-aarch64-unknown-linux-gnu>
vte-aarch64-unknown-linux-gnu> bindings/gir/meson.build:27:2: ERROR: Dependency "gobject-introspection-1.0" not found, tried pkgconfig
vte-aarch64-unknown-linux-gnu>
vte-aarch64-unknown-linux-gnu> A full log can be found at /build/vte-0.68.0/build/meson-logs/meson-log.txt
```
