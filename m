From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 22:34:58 +0000
Message-ID: <93725.c669556794@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-669556794
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

managed to get at least catia working by changing [the `libjackso=` line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/cadence/default.nix#L38) in the cadence build with a path to the pipewire libjack.so (can't just override `libjack2 = pipewire.lib` because it's in a subdirectory. maybe we should provide a package that can be a slot-in replacement?). the rest of cadence seems to depend on jackdbus.
