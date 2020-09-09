From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Wed, 09 Sep 2020 12:17:33 +0000
Message-ID: <97433.c689524060@nixpkgs.nixlore.dev>
In-Reply-To: <97433@nixpkgs.nixlore.dev>
References: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433#issuecomment-689524060
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody interested, here is my current work-around for being able to run `nixos-rebuild switch`:

```nixos-rebuild build && sudo nix-env -p /nix/var/nix/profiles/system --set $(readlink -f ./result) && NIXOS_INSTALL_BOOTLOADER=1 sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER ./result/bin/switch-to-configuration switch```
