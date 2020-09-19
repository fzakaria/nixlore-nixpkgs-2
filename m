From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Sat, 19 Sep 2020 21:38:20 +0000
Message-ID: <93725.c695358804@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-695358804
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, here is the issue I run into with SANE:

```
building the system configuration...
error: The unique option `environment.sessionVariables.LD_LIBRARY_PATH' is defined multiple times, in:
 - /home/john/Sources/nixpkgs/nixos/modules/services/hardware/sane.nix
 - /home/john/Sources/nixpkgs/nixos/modules/services/desktops/pipewire.nix.
(use '--show-trace' to show detailed location information)
```

The configuration looks like this:

```
{
  hardware.sane.enable = true;
  ...
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    jack.enable = true;
    pulse.enable = true;
  };
}
```
