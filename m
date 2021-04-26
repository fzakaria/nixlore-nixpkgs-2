From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 0.3.25 -> 0.3.26
Date: Mon, 26 Apr 2021 15:48:04 +0000
Message-ID: <120748.rc620424471@nixpkgs.nixlore.dev>
In-Reply-To: <120748.patch.669c58bd1c17@nixpkgs.nixlore.dev>
References: <120748@nixpkgs.nixlore.dev> <120748.patch.669c58bd1c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120748#discussion_r620424471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/0055-pipewire-media-session-path.patch b/pkgs/development/libraries/pipewire/0055-pipewire-media-session-path.patch
> @@ -18,10 +18,10 @@ index 5c4d1af0..7296220f 100644
> [...]
>  @@ -10,7 +10,7 @@ install_data(
>   systemd_config = configuration_data()
> - systemd_config.set('PW_BINARY', join_paths(pipewire_bindir, 'pipewire'))
> - systemd_config.set('PW_PULSE_BINARY', join_paths(get_option('pipewire_pulse_prefix'), 'bin/pipewire-pulse'))
> --systemd_config.set('PW_MEDIA_SESSION_BINARY', join_paths(pipewire_bindir, 'pipewire-media-session'))
> -+systemd_config.set('PW_MEDIA_SESSION_BINARY', join_paths(get_option('media-session-prefix'), 'bin/pipewire-media-session'))
> + systemd_config.set('PW_BINARY', pipewire_bindir / 'pipewire')
> + systemd_config.set('PW_PULSE_BINARY', get_option('pipewire_pulse_prefix') / 'bin' / 'pipewire-pulse')

To reduce diff noise, we should probably keep 'bin/pipewire-pulse'. Same elsewhere.
