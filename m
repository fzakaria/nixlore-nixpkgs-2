From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Sun, 21 Aug 2022 10:03:07 +0000
Message-ID: <186963.c1221513481@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221513481
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I confirm this was the culprit.
For those who find this issue, here's my solution: https://github.com/PaulGrandperrin/nix-systems/blob/9fba176d500112b57f96ac69edf006ccc72da3e1/flake.nix#L571
```nix
powerUpCommands = lib.mkBefore ''[ "$IN_NIXOS_SYSTEMD_STAGE1" = "true" ] || ${pkgs.kmod}/bin/modprobe brcmfmac''; # must not run in stage1 because module loading is not ready yet
```

It is not possible to use regular chroot detection (like https://github.com/systemd/systemd/blob/c15d1ac2c4e8ce46c6d07621f7d5531cbc2160a8/src/basic/virt.c#L872) because `/proc` is not mounted in the chroot (https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/system/boot/systemd/initrd.nix#L464), but `IN_NIXOS_SYSTEMD_STAGE1` is set here https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/system/boot/systemd/initrd.nix#L467.


A much better solution would be to prevent `post-resume.service` (https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/config/power-management.nix#L70) from running before stage 2.

I'm still not very good with `systemd` services ordering but I'll give it a shoot, it would solve this issue once and for all.
