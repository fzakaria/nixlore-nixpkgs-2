From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Mon, 23 Nov 2020 06:37:03 +0000
Message-ID: <104553.rc528492983@nixpkgs.nixlore.dev>
In-Reply-To: <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528492983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/pipewire-pulse-path.patch b/pkgs/development/libraries/pipewire/pipewire-pulse-path.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/src/daemon/systemd/user/meson.build
> ++++ b/src/daemon/systemd/user/meson.build
> +@@ -6,7 +6,8 @@ install_data(
> + 
> + systemd_config = configuration_data()
> + systemd_config.set('PW_BINARY', join_paths(pipewire_bindir, 'pipewire'))
> +-systemd_config.set('PW_PULSE_BINARY', join_paths(pipewire_bindir, 'pipewire-pulse'))
> ++pipewire_pulse_bindir = join_paths(get_option('pipewire_pulse_prefix'), get_option('bindir'))

`bindir` might become an absolute path if we add `bin` output. In that case, it would point to that input instead so using `bin` directly will be safer.
