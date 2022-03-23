From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Wed, 23 Mar 2022 12:22:22 +0000
Message-ID: <165125.c1076314730@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1076314730
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering your edit: Because that is triggered by a config file. The config file (including the `{ path = "pactl"        args = "load-module module-always-sink" }` line) comes from the pipewire NixOS module, which is up to date and is not affected by the stale symlink. Your `/etc` is not stale, but since you have both versions of pipewire-pulse in the Nix store (GCing should delete the old one), the symlinks are causing a version mismatch. This PR just works around this invalidation issue, it would probably work even if you replaced "pulseaudio" by any other package in `systemd.user.services.pipewire-pulse.path = [ pkgs.pulseaudio ];`.

I'd delete `~/.config/systemd/user/pipewire-pulse.service` so systemd can recreate it (or not even recreate it, since I don't have `pipewire.service` or `pipewire-pulse.service` symlinks in `~/.config/systemd/user` and everything works here).
