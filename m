From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Sat, 19 Sep 2020 16:04:20 +0000
Message-ID: <93725.c695308667@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-695308667
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to still work for me after rebasing off of master so that shouldn't be the issue.

- Check that `LD_LIBRARY_PATH` points to the right directory `/run/current-system/sw/lib/pipewire` and that that directory both exists and contains the correct files.
- Try using `pw-pulse` and/or `pw-jack` and see if they work since they should do the same thing.
- Make sure that you not only enabled `services.pipewire.enable` but also `services.pipewire.pulse.enable` and/or `services.pipewire.jack.enable`.
- Also make sure that both `pulseaudio` and `jack` are disabled in your NIxOS config.
