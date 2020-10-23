From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:40:22 +0000
Message-ID: <93725.rc511115443@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510563056@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510563056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511115443
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/alsa-profiles-use-libdir.patch b/pkgs/development/libraries/pipewire/alsa-profiles-use-libdir.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -53,7 +53,7 @@ endif
> + 
> + spa_plugindir = join_paths(pipewire_libdir, spa_name)
> + 
> +-alsadatadir = join_paths(pipewire_datadir, 'alsa-card-profile', 'mixer')
> ++alsadatadir = join_paths(pipewire_libdir, '..', 'share', 'alsa-card-profile', 'mixer')

This directory is actually used by the SPA plugin and not the compatibility layer. The reason it was moved to `pipewire_libdir` is that there is a direct dependency link to which was causing cyclic dependencies. It might make more since to move it to `$lib/lib/spa-0.2/alsa/mixer` to make it more obvious.

The compatibility layer directories are `$lib/lib/alsa-lib` and `$out/share/alsa`. These could be moved to a separate output but are quite small and wouldn't remove the dependency on `alsaLib` due to the previously mentioned SPA plugin. I am open to this if it is preferred though.
