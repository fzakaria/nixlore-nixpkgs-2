From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Sat, 20 Apr 2024 22:10:43 +0000
Message-ID: <260754.c2067800591@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2067800591
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RyanGibb Do you or anyone else know a way to create directly an sd image that could be `dd` onto the sd (or nvme ssd with https://github.com/worproject/rpi5-uefi v0.3)? I believe it should be possible with https://github.com/nix-community/nixos-generators/ but i don't understand that library well enough yet.

Indeed it is. Nixpkgs [contains](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/sd-card/sd-image.nix) a NixOS module to create an SD image. It looks like nixos-generators [uses](https://github.com/nix-community/nixos-generators/blob/master/formats/sd-aarch64.nix) this under the hood. See an example [here](https://github.com/RyanGibb/nixos/blob/master/hosts/shrew/sd-image.nix), though I don't think I ever got it working due to cross compilation issues https://github.com/NixOS/aarch64-build-box/pull/182
