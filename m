From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with raspberry pi with flakes
Date: Mon, 24 Jan 2022 07:31:11 +0000
Message-ID: <156356.c1019797870@nixpkgs.nixlore.dev>
In-Reply-To: <156356@nixpkgs.nixlore.dev>
References: <156356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156356#issuecomment-1019797870
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the response, you are correct. The issue was that the following options worked on nixos stable but not on nixos unstable:
```
  boot.loader.raspberryPi = {
    enable = true;
    version = 4;
  };
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;
```
Where it worked if I removed the last option. The flake issue was just me being dumb and forgetting to update my flake config properly instead of just the `/etc/nixos` one. Strangely the error message actually pointed me in the right direction when building with `nixos-rebuild switch` instead of `nixos-rebuild switch --flake .#`.
