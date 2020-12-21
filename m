From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix "nixos-rebuild build-vm-with-bootloader" for EFI systems
Date: Mon, 21 Dec 2020 07:25:44 +0000
Message-ID: <107275.c748813031@nixpkgs.nixlore.dev>
In-Reply-To: <107275@nixpkgs.nixlore.dev>
References: <107275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107275#issuecomment-748813031
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails if systemd-boot is not used. Minimal way to reproduce:
```
nix-build -E '(import ./nixos {
  configuration = {
    boot.loader.efi.canTouchEfiVariables = true;
  };
}).vmWithBootLoader'
```
