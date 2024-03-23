From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Sat, 23 Mar 2024 19:08:04 +0000
Message-ID: <130882.c2016578154@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2016578154
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I actually fixed my issue using `sudo alsactl init` the first tine and enabling `sound.enable = true;` to persist it accross boot. Cf #294048 for webcam support.

Without my [kernel overrides](https://github.com/workflow/dotfiles/blob/fe458ebe54c659baadc9ee0a503edd4b971864a1/machines/flexbox/system.nix#L22) the internal mic is still not working on `6.1.76`.
The kernel options above are now enabled by default, but this line is still required:
` options snd-hda-intel model=auto, enable_msi=1`

Running `sudo alsactl init` gives the following error:
```
Found hardware: "HDA-Intel" "Nvidia GPU 93 HDMI/DP" "HDA:10de0093,1028098f,00100100" "0x1028" "0x098f"
Hardware is initialized using a generic method
alsa-lib main.c:846:(execute_sequence) exec '/bin/rm -rf /var/lib/alsa/card1.conf.d' failed (exit code 1)
```

likely because it's already enabled, my `sound.enable` was on.
