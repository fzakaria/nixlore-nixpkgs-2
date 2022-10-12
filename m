From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Wed, 12 Oct 2022 05:42:54 +0000
Message-ID: <182966.c1275618577@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1275618577
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora The test script is not correct. You need to disable virtio keyboard for it to work:
```
  nodes.machine = { pkgs, ... }:
    {
      documentation.enable = false;
      users.users.root.password = "";
      services.udev.extraHwdb =
        ''
          evdev:name:AT Translated Set 2 keyboard:*
           KEYBOARD_KEY_2c=x  # z -> x
           KEYBOARD_KEY_2d=z  # x -> z
        '';
      virtualisation.qemu.virtioKeyboard = false;
    };

```
