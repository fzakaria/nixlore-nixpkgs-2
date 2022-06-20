From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: allow tests to customize partition layout
Date: Mon, 20 Jun 2022 08:18:06 +0000
Message-ID: <177963.c1160123541@nixpkgs.nixlore.dev>
In-Reply-To: <177963@nixpkgs.nixlore.dev>
References: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963#issuecomment-1160123541
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies for being a bit slow

Don't worry. Everyone contributes at their own pace.

> About using `mkForce`: `mkVMOverride` (which is used in `qemu-vm.nix`) has a higher priority than `mkForce`.

Ohh. I made a mistake. I thought they were the other way around. Changing them is a rather breaking change.

I think we've reached the point where `nixosTest` and `nixos-rebuild build-vm` have different requirements. A more sustainable solution I think is to refactor the module, to split it up into distinct modules with their own purposes and a common module. Probably most of it can be in the common module.
One trick we might use is a `mkVMOverride`-like function with a new name, that is not in `lib`, but in an internal option, so that we can make it behave the right way for each of the use cases. I'd like to avoid that if possible though.
