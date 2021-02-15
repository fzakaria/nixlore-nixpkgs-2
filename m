From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 15 Feb 2021 13:39:04 +0000
Message-ID: <102547.c779230572@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-779230572
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > "Ignore the PipeWire implementation" sounds fishy.
> 
> Maybe he is using old pipewire version with the libpulse shim?

```
root@thinkpad> nix-shell -p pipewire                                      ~
[nix-shell:~]# pipewire --version
pipewire
Compiled with libpipewire 0.3.18
Linked with libpipewire 0.3.18
```

As I say - this only affects (so far) AppImage based apps - I haven't yet figured out why. The audio does still play but a few observations:

- AppImage based apps don't show up under "Volume Levels" under GNOME Settings - Sound options. (either with PipeWire or Pulse)
- Audio for ALL apps works with both but with Pulse the default output device is respected by AppImage based apps meanwhile with PipeWire they are not and the inbuilt laptop speakers in my case are used as default despite not being set as the default in any settings at all.
- Chrome (for example) works flawlessly either way - with either Pulse or PipeWire and respects the default output being set in GNOME settings.

The block I'm using to test here is:

```
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    pavucontrol
  ];

  hardware.pulseaudio.enable = false;

  programs.dconf.enable = true;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  users.extraUsers.chrisaw.extraGroups = [ "audio" ];
}
```

Hopefully this provides some useful context to the issue I'm seeing here.
