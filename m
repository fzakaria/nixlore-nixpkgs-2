From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:43:39 +0000
Message-ID: <93725.rc511118212@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510563056@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510563056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511118212
X-GitHub-Login: jtojnar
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

I guess this is fine for now, thanks for the explanation.
