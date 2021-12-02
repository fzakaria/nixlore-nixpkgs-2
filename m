From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 15:19:34 +0000
Message-ID: <148257.rc761196310@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761123339@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761123339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761196310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -113,6 +111,7 @@ stdenv.mkDerivation rec {
>      at-spi2-core
>      enchant2
>      libepoxy
> +    geoclue2

Adding a filter in `stdenv.mkDerivation` would incur performance cost to everything just for a few instances. Also it might mask passing `null` by accident.

I am not sure what the connection between geolocation and secret service is but would not then a similar equivalence `(geoclue2 != null) ↔(libsecret != null)` exist in the new scheme? I would say that for a feature with multiple dependencies, it is clearer to split out the controlling parameter `assert enableGeolocation -> (geoclue2 != null && libsecret != null)` rather than have `geoclue2` play both roles `assert geoclue2 != null -> libsecret != null`. When properly implemented, it should also be less cumbersome to use – `webkitgtk.override { enableGeolocation = false; }` would disable all geolocation dependencies.
