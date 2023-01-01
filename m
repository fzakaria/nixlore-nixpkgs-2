From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: disable pipewireSupport in mpv to fix segfault
Date: Sun, 01 Jan 2023 21:41:35 +0000
Message-ID: <208641.c1368542597@nixpkgs.nixlore.dev>
In-Reply-To: <208641@nixpkgs.nixlore.dev>
References: <208641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208641#issuecomment-1368542597
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(After a bit more testing.)

* This patch seems necessary only when using `hardware.pulseaudio.enable` (so e.g. NixOS GNOME users need this).
* If you run pipewire instead of pulseaudio, the pulseaudio emulation works fine. I tested with this config:

```
  # NixOS GNOME module enables pulseaudio, so we must turn it off.
  hardware.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;  # enable pulseaudio server emulation
  };
```

I didn't test, but would guess this patch cause a regression if you run pipewire without pulse(audio) emulation.
