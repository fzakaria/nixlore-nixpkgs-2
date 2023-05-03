From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot` not working in an `lxd` container
Date: Wed, 03 May 2023 17:36:24 +0000
Message-ID: <228764.c1533442458@nixpkgs.nixlore.dev>
In-Reply-To: <228764@nixpkgs.nixlore.dev>
References: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764#issuecomment-1533442458
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments everyone! I spent a few minutes poking around and found a few things.

> I don't know a lot about lxc, but these unconditional commands look rather suspicious:

By commenting out this line the new generation is not created, though `nixos-rebuild boot`+`reboot` still doesn't activate the new generation. More on that below...


> Could you comment the switch-to-configration output as well?

- The `switch-to-configuration.pl` doesn't do much when called via `nixos-rebuild boot` - it [calls `exit` pretty early](https://github.com/NixOS/nixpkgs/blob/1a411f23ba299db155a5b45d5e145b85a7aafc42/nixos/modules/system/activation/switch-to-configuration.pl#L107).
- The `nixos-rebuild.sh` script, which calls `switch-to-configuration.pl`, looks to be [properly installing a profile](https://github.com/NixOS/nixpkgs/blob/5dab6490fe6d72b3f120ae8660181e20f396fbdf/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L520) as it should.
- Our `lxd` module includes [an activation script to replace `/sbin/init`](https://github.com/NixOS/nixpkgs/blob/1a411f23ba299db155a5b45d5e145b85a7aafc42/nixos/modules/virtualisation/lxc-container.nix#L195) which `lxd` will use to boot the new system... but since we are running `nixos-rebuild boot` this replacement of `/sbin/init` never happens, which is the cause of the problem here! I confirmed that if I manually replace `/sbin/init` and reboot everything regarding `nixos-rebuild boot` works as expected.

---

I don't think `nixos-rebuild boot` will execute any code from the module system directly (ie. activation scripts). So how do we teach `nixos-rebuild boot` to run `ln -fs $systemConfig/init /sbin/init`?

I appreciate any and all thoughts on this topic :bowing_man:
