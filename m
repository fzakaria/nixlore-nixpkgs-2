From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate: reformat nix expressions and use git repository to list versions for the update script
Date: Fri, 22 Jul 2022 14:33:46 +0000
Message-ID: <181225.rc927713963@nixpkgs.nixlore.dev>
In-Reply-To: <181225.rc924340409@nixpkgs.nixlore.dev>
References: <181225@nixpkgs.nixlore.dev> <181225.rc924340409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181225#discussion_r927713963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmatemixer/default.nix b/pkgs/desktops/mate/libmatemixer/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, stdenv
> +, fetchurl
> +, pkg-config
> +, gettext
> +, glib
> +, alsaSupport ? stdenv.isLinux
> +, alsa-lib
> +, pulseaudioSupport ? config.pulseaudio or true

> Are `stdenv.isLinux or false` and `stdenv.isLinux` equivalent?

yes. It is only required for config.pulseaudio because that is most of the times undefined.
