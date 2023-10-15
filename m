From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Sun, 15 Oct 2023 21:07:48 +0000
Message-ID: <259976.c1763504209@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1763504209
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test works for me.

My audio config (excluding bluetooth stuff):
```nix
  hardware.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    audio.enable = true;
    # Support alsa programs
    alsa.enable = true;
    alsa.support32Bit = true;
    # Support pulseaudio programs
    pulse.enable = true;
    # Support JACK programs
    jack.enable = true;
  };
```
