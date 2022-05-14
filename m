From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: fix Darwin build
Date: Sat, 14 May 2022 07:42:02 +0000
Message-ID: <168173.rc872947100@nixpkgs.nixlore.dev>
In-Reply-To: <168173.rc872876358@nixpkgs.nixlore.dev>
References: <168173@nixpkgs.nixlore.dev> <168173.rc872876358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168173#discussion_r872947100
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -54,9 +59,14 @@ stdenv.mkDerivation rec {
>      libev
>      libmicrohttpd
>      ncurses
> -    pulseaudio
>      taglib
> -  ] ++ lib.optional systemdSupport systemd;
> +  ] ++ lib.optional systemdSupport [

D'oh! 🤦 Thanks @Artturin! I've put #172990 up for review to address this.
I do see uses of `lib.optional` is several other `default.nix` files, I should revisit the Nix documentation to understand the difference.
