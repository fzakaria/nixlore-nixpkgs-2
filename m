From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box86: init at 0.2.6
Date: Wed, 05 Jun 2024 21:26:44 +0000
Message-ID: <174113.c2150990906@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113#issuecomment-2150990906
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nix-build "<nixpkgs>" --argstr system "i686-linux" --no-out-link -A $lib`
>
> You would need to use some 32-bit ARM system there, assuming you're building on a 64-bit ARM device. I.e. `armv7l-linux`.

yeah, [you're right](https://github.com/ptitSeb/box86#:~:text=You%20NEED%20a%2032%2Dbit%20subsystem%20to%20run%20and%20build%20Box86.%20Box86%20is%20useless%20on%2064%2Dbit%20only%20systems), copy that, thanks! But for what I see it can be used inside a 32bit chroot, and is even needed to run something like steam. I'm looking into creating a 32bit chroot now, perhaps with `nixos-container`. Trying to follow [this guide](https://github.com/Raezroth/Linux-ARM-Gaming-Chroot/blob/master/Docs/create-chroot.md) rn. Trying to understand what `dpkg --add-architecture armhf` does, and what the nixOS alternative would be for now

Something I also want to look into is using `systemd-binfmt` to make it automatically run the executables, ideally for me I would make a module that could change qemu emulation to box86/box64 emulation. I think [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/binfmt.nix) should be the relevant code that I'd have to look at in that case

Tangent aside, if this works and were to be merged, I'm also oblivious as to what would be the cross platform alternative to what I'm using rn to build `box86` in my `aarch64`
```nix
let
  crossPkgs = pkgsCross.armv7l-hf-multiplatform;
in
crossPkgs.stdenv.mkDerivation rec {
[...]
```
