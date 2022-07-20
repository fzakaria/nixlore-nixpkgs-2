From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.55 -> 0.3.56
Date: Wed, 20 Jul 2022 22:18:35 +0000
Message-ID: <182260.rc926098336@nixpkgs.nixlore.dev>
In-Reply-To: <182260.patch.bbe8931b3619@nixpkgs.nixlore.dev>
References: <182260@nixpkgs.nixlore.dev> <182260.patch.bbe8931b3619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182260#discussion_r926098336
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -104,13 +104,6 @@ let
> [...]
>        ./0095-spa-data-dir.patch
> -
> -      # FIXME: fix JACK crash with Ardour6, recommended by upstream, remove in .55
> -      (fetchpatch {
> -        name = "fix-jack-crash";
> -        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/40552a0e914c3aef48ce59ce1bfb9d80516aa893.patch";
> -        sha256 = "sha256-ifVVBoloq1ILgKDPSjjpaw0kbzl+Ok6PZcjG3rsfRuU=";
> -      })

Please also remove fetchpatch from the derivation inputs if it is no longer needed.
