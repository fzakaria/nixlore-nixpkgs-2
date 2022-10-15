From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: 11.5.2 -> 11.5.4
Date: Sat, 15 Oct 2022 22:01:00 +0000
Message-ID: <195780.rc996359193@nixpkgs.nixlore.dev>
In-Reply-To: <195780.rc996090574@nixpkgs.nixlore.dev>
References: <195780@nixpkgs.nixlore.dev> <195780.rc996090574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195780#discussion_r996359193
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -97,17 +97,19 @@ let
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
>          "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
>          "https://tor.calyxinstitute.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"
> +        "https://archive.torproject.org/tor-package-archive/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz"

I prefer to keep dist.torproject.org first, because it is the official download server. I could imagine that archive.torproject.org may be a bit less powerful than the former, although I have no proof for that. For example, neither the [readme](https://archive.torproject.org/README.txt) nor the (old) [blog post](https://blog.torproject.org/archivetorprojectorg-now-live/) mention bandwidth limitations. So maybe the purpose of dist.torproject.org vs. archive.torproject.org is just to make mirroring Tor Project's files easier and less expensive for those who want to provide a mirror.
