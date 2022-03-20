From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.4.4 -> 30.0.0
Date: Sun, 20 Mar 2022 18:43:03 +0000
Message-ID: <164868.rc830657457@nixpkgs.nixlore.dev>
In-Reply-To: <164868.rc830654990@nixpkgs.nixlore.dev>
References: <164868@nixpkgs.nixlore.dev> <164868.rc830654990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164868#discussion_r830657457
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -137,24 +140,15 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    # Install official branding icons
> +      ./other-licenses/branding/palemoon/official/palemoon.desktop
>      for iconname in default{16,22,24,32,48,256} mozicon128; do
>        n=''${iconname//[^0-9]/}
>        size=$n"x"$n
> -      install -Dm644 ./palemoon/branding/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png
> +      install -Dm644 ./other-licenses/branding/palemoon/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png

All branding ("official", "beta", "unstable" etc) except the MPL2.0-licensed "unofficial" one (which is included for building convenience and intended to be replaced for distribution) has been moved to `other-licenses/branding/palemoon` in this major release.

The licensing situation itself is unchanged: The branding is (and always have been) under a [non-MPL2.0 license](https://repo.palemoon.org/MoonchildProductions/Pale-Moon/src/branch/master/other-licenses/branding/palemoon/LICENSE) that gives Moonchild Productions exclusive ownership of the branding & "Pale Moon" name. [This post](https://forum.palemoon.org/viewtopic.php?f=24&t=26031) outlines when the official branding may be used for distributed source builds.

tl;dr just the same as always w/r/t permitted compilers, mozconfig settings, use of in-tree libraries, no modifications to defaults etc.
