From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Thu, 02 Dec 2021 15:38:19 +0000
Message-ID: <148257.rc761214896@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc761123339@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc761123339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r761214896
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -113,6 +111,7 @@ stdenv.mkDerivation rec {
>      at-spi2-core
>      enchant2
>      libepoxy
> +    geoclue2

ehm, you missed that libsecret and geoclue2 are actually completely independent, the real conflict is between `assert` and `override`/`overrideAttrs` which don't work as expected (e.g. you can pass an updated parameter, but the original parameter at `callPackage` "calltime" after recusion through overlays gets used, so when globally setting `geoclue2=null;` in an overlay, the assert is always hit without any way to work around that)
also, I think the option is pretty redundant, especially with the assert in place.
