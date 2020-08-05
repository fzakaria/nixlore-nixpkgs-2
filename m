From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 08:19:18 +0000
Message-ID: <93725.rc465555730@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.89021b9a1888@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.89021b9a1888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r465555730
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
> ++alsadatadir = join_paths(pipewire_libdir, 'alsa-card-profile', 'mixer')

Can we just change the output instead of the whole path so it is less confusing. For example using:

```suggestion
+alsadatadir = join_paths(pipewire_libdir, '..', 'share', 'alsa-card-profile', 'mixer')
```
