From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-sharing: init at 0.2.2
Date: Fri, 12 Jan 2024 12:53:28 +0000
Message-ID: <259976.c1889116521@nixpkgs.nixlore.dev>
In-Reply-To: <259976@nixpkgs.nixlore.dev>
References: <259976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259976#issuecomment-1889116521
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 259976` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- audio-sharing
```
{
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
  };
```
For me it is still working, on unstabe `24.05.20240108.317484b (Uakari)`. (`nixos-version`)
