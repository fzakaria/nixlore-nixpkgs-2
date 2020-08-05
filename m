From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 23:01:58 +0000
Message-ID: <93725.c669588179@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-669588179
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried running `jackdbus` but it gives `jackdbus: symbol lookup error: jackdbus: undefined symbol: jack_error_callback`.

that symbol is defined in pipewire's `libjack.so` so i tried adding that to `LD_PRELOAD`, which granted me `jackdbus: symbol lookup error: jackdbus: undefined symbol: jackctl_server_get_drivers_list`

this seems to be from jack2's `libjackserver.so` but is not defined in pipewire's version of that library, so i think i'm stuck unless pipewire decides to implement `jackdbus` or all of the requisite functions.
