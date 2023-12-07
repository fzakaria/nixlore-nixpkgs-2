From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Thu, 07 Dec 2023 17:35:52 +0000
Message-ID: <123784.c1845795495@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-1845795495
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried simplest pipewire setup from nixoswiki
```nix
security.rtkit.enable = true;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  # If you want to use JACK applications, uncomment this
  #jack.enable = true;
};
```

and it seem to be working fine. (not counting some kde bugs like not auto switching to headphones sometimes, other times switching, but still displaying the wrong icon in tray)

But what is a little bit of a dealbreaker is that firefox(flatpak) while playing videos eats up 1.5-2 times more CPU compared to setup with pulseaudio. And it's not pipewire process, but firefox that's eating extra cpu. (at least as seen by htop)
Not sure what's happening here.


As for pulseaudio situation - there is more detailed description with `journalctl` logs here [in discourse](https://discourse.nixos.org/t/bluetooth-pulseaudio-problems-after-23-05-23-11-update/36557). (for example, i cannot reproduce p.2 from my prev post any more - can consider that to be a fluke; and device always working after sleep, just never from the first attempt...)
