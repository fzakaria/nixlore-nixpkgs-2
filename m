From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Wed, 22 Mar 2023 17:59:07 +0000
Message-ID: <220332.c1480023084@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#issuecomment-1480023084
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following config module that I fail to convert to a new way:

```nix
{ ... }:
{
  # rtkit is optional but recommended
  security.rtkit.enable = true;
  services.pipewire.enable = true;
  # emulation layers:
  services.pipewire.alsa.enable = true;
  services.pipewire.alsa.support32Bit = true;
  services.pipewire.pulse.enable = true;
  # allow other user use sound by absolute address:

  services.pipewire.config.pipewire-pulse = {
    "pulse.properties" = {
      "server.address" = [
        # default:
        "unix:native"
        # extension:
        "unix:/tmp/pulse-for-all"
      ];
    };
  };
  hardware.pulseaudio.extraClientConf = ''
    default-server=unix:/tmp/pulse-for-all
  '';
  # Also add an activation:
  # ~/.config/systemd/user/pipewire-pulse.socket.d:
  #   [Socket]
  #   ListenStream=/tmp/pulse-for-all
}
```

Specifically `services.pipewire.config.pipewire-pulse` now fails with:

```
       error:
       Failed assertions:
       - The option definition `services.pipewire.config' in `/etc/nixos/pipewire.nix' no longer has any effect; please remove it.
       Overriding default Pipewire configuration through NixOS options never worked correctly and is no longer supported.
       Please create drop-in files in /etc/pipewire/pipewire.conf.d/ to make the desired setting changes instead.
```

I tried a few override types via `/etc/pipewire/pipewire.conf.d/` and all of them failed. Just adding something like

```
{
  "pulse.properties": {
    "server.address": [
      "unix:native",
      "unix:/tmp/pulse-for-all"
    ],
  },
}
```

does not work. Do I need to copy the full config file to recover from the breakage?
