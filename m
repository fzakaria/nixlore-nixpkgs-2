From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: fix Darwin build
Date: Fri, 13 May 2022 22:34:33 +0000
Message-ID: <168173.rc872876358@nixpkgs.nixlore.dev>
In-Reply-To: <168173.patch.037ec9ab0d7f@nixpkgs.nixlore.dev>
References: <168173@nixpkgs.nixlore.dev> <168173.patch.037ec9ab0d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168173#discussion_r872876358
X-GitHub-Login: Artturin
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

These should be `lib.optionals`
