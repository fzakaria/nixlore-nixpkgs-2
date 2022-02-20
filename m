From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: honor systemdSupport attr
Date: Sun, 20 Feb 2022 00:27:01 +0000
Message-ID: <160967.rc810552584@nixpkgs.nixlore.dev>
In-Reply-To: <160967.rc810550018@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev> <160967.rc810550018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967#discussion_r810552584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
> @@ -25,9 +25,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [ systemd ];
> +  buildInputs = lib.optionals systemdSupport [ systemd ];
>  
> -  mesonFlags = [ "-Dlibseat-logind=systemd" "-Dlibseat-builtin=enabled" ];
> +  mesonFlags = if systemdSupport
> +               then [ "-Dlibseat-logind=systemd" "-Dlibseat-builtin=enabled" ]
> +               else [ "-Dserver=enabled" "-Dseatd=enabled" "-Dlogind=disabled" "-Dauto_features=auto" ];

Please see newly-pushed patch.

I've been carrying this patch for a while (through the libseat->seatd rename).  It looks like at some point seatd renamed their options, and meson silently allows options it doesn't understand (ugh).  I pruned the inert options.
