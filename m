From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Fri, 11 Mar 2022 12:23:26 +0000
Message-ID: <163066.c1065065988@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1065065988
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm without looking deeply into it, I'm guessing the problem is that wireplumber [always enables its alsa listener by default](https://gitlab.freedesktop.org/pipewire/wireplumber/-/blob/b3446efa164b49663438c3b31ee9c0357b3016aa/src/config/main.lua.d/90-enable-all.lua#L9) and we don't have any way of configuring that via nix yet.

Can you try if it works with pipewire-media-session if you disable all the audio stuff? This should cause alsa-monitor to never get loaded in pipewire:
```nix
hardware.pulseaudio.enable = true;

services.pipewire = {
  enable = true;

  # Enable the (deprecated) media-session session manager instead of wireplumber
  media-session.enable = true;
  wireplumber.enable = false;

  # Disable everything that causes pipewire to interact with alsa devices
  alsa.enable = false;
  pulse.enable = false;
  jack.enable = false;
};
```
