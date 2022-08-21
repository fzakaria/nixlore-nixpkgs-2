From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Sun, 21 Aug 2022 15:55:41 +0000
Message-ID: <186963.c1221572501@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221572501
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted to try out that first idea, here's a hacky way to do it without patching nixpkgs:

```
boot.initrd.systemd.services = {
  initrd-nixos-activation.serviceConfig.ExecStartPre = "/bin/mount --bind /sysroot/nix/store /nix/store";

  # I thought this would be needed but it looks like it just causes the boot to fail.
  # initrd-switch-root.serviceConfig.ExecStartPre = "/bin/umount /nix/store";
};
```
