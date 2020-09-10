From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Thu, 10 Sep 2020 19:46:55 +0000
Message-ID: <93725.c690678922@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-690678922
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just finishing up some testing and bug fixing. I just pushed the changes I made so it should be ready. I also went ahead and bumped the version since you mentioned it. What's the best way to get this merged soon?

As far as I know, there aren't any good ways to directly configure PipeWire at the moment. [WirePlumber](https://pipewire.pages.freedesktop.org/wireplumber/daemon/configuration.html) should be used in the future which will hopefully improve this situation. If you need to mess with the `/etc/pipewire/pipewire.conf` file then you can set the `PIPEWIRE_CONFIG_FILE` variable. If you need to debug something `PIPEWIRE_DEBUG=4` should help. These can be set in nix using `systemd.user.services.pipewire.environment`.
