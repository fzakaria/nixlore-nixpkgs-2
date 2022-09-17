From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: fallback to web.archive.org links
Date: Sat, 17 Sep 2022 21:57:41 +0000
Message-ID: <191492.rc973632678@nixpkgs.nixlore.dev>
In-Reply-To: <191492.patch.9ddcd7dde6a9@nixpkgs.nixlore.dev>
References: <191492@nixpkgs.nixlore.dev> <191492.patch.9ddcd7dde6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191492#discussion_r973632678
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -95,6 +95,7 @@ let
>      x86_64-linux = fetchurl {
>        urls = [
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
> +        "https://web.archive.org/web/20220916130350/https://tor.eff.org/dist/torbreawser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"

Not sure if that's a good idea: when updating the version now, the `web.archive.org` link will be brokne because of the "timestamp", correct?

Not sure what would be a better solution here, though.
