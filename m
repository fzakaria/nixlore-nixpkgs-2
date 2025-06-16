From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Mon, 16 Jun 2025 13:04:48 +0000
Message-ID: <156121.c2976580768@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-2976580768
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can actually do `nixos-rebuild switch --install-bootloader` which is slightly better UX

`--install-bootloader` didn't have an effect for me. I had to use:

```
NIXOS_INSTALL_BOOTLOADER=1 /nix/store/...-nixos-system-myhostname-24.05pre-git/bin/switch-to-configuration 
```

when switching my existing MBR+grub setup live to EFI+GPT+systemd-boot.
