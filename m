From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Fri, 25 Jul 2025 11:49:55 +0000
Message-ID: <239490.c3117498193@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-3117498193
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to work for me in a NixOS VM with these options:
```nix
  services.spice-vdagentd.enable = true;
  services.xserver.displayManager.sessionCommands =
    ''
      # start the per-session agent
      spice-vdagent
    '';

  virtualisation.qemu.options =
    [ "-vga qxl"
      "-display spice-app,gl=on"
      "-spice seamless-migration=on,gl=on"
      "-device virtio-serial -chardev spicevmc,id=vdagent,debug=0,name=vdagent"
      "-device virtserialport,chardev=vdagent,name=com.redhat.spice.0"
    ];
```
and selecting the "automatically resize guest display" option in `spicy` (or `remote-viewer`).

The last time I used this feature was around 2023, now it doesn't work anymore. If I roll everything back to NixOS 22.05 and run `spice-vdagentd` in debug mode I see
```
spice-vdagentd: invalid message size for VDAgentMonitorsConfig
```
So it looks like there some sort of incompatibility between the SPICE client and QEMU. Maybe different versions of `spice-protocol` are being used?

Instead, on NixOS 25.05 I see nothing at all being exchanged betwen host and guest when the window is resize (checked with `strace`). Very strange.
