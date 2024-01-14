From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: suggest yubikey-personalization, fix restartTriggers
Date: Sun, 14 Jan 2024 22:53:13 +0000
Message-ID: <238474.c1891099960@nixpkgs.nixlore.dev>
In-Reply-To: <238474@nixpkgs.nixlore.dev>
References: <238474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238474#issuecomment-1891099960
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, folks.

Sorry I'm late to the party. I've been reviewing the changes, and I think something is not right.

As you can see [here](https://github.com/NixOS/nixpkgs/blob/093fc41d0220e2940b98e5e027c43cb61e2e69cd/nixos/modules/services/hardware/pcscd.nix#L14), the `plugins` will only have an effect if they contain a `pcsc/drivers` directory. I just checked, and `yubikey-personalization` does not provide it, so it has no effect. Note that the `plugins` key is not used anywhere else, so this is the only place where it can have an effect.

As per @SuperSandro2000 comment of the commit ("suggest yubikey-personalization for additional udev rules"), I think that what he meant is achieved by:

`services.udev.packages = [pkgs.yubikey-personalization];`

which produces the desired effect (as documented in the [wiki](https://wiki.nixos.org/wiki/Yubikey)).

Hope that it helps.
