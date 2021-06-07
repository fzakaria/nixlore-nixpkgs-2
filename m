From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 15:12:19 +0000
Message-ID: <126082.rc646684264@nixpkgs.nixlore.dev>
In-Reply-To: <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev> <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#discussion_r646684264
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
> @@ -12,36 +22,62 @@ stdenv.mkDerivation rec {
> [...]
>      gst-plugins-bad
>      gst-plugins-ugly
> -  ];
> -  buildInputs = [
> -    glib gdk-pixbuf cairo
> -    mime-types pango gtk3
> -    glib-networking gsettings-desktop-schemas
> -    xclip notify-osd enchant

`xclip` in `buildInputs` doesn't have any effect because it's a CLI tool, not a library. I've added `xclip` to the wrapper instead.
