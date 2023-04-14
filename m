From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 12:52:09 +0000
Message-ID: <225191.c1508459605@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1508459605
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I suspect it would be very welcome by anyone wanting to build coreboot for their platform
> 
> You mean for platforms that have been removed in the latest coreboot version
> 
> Can you send me the nix expression you are using to build coreboot 4.11? I would be happy to help with making it build with a more recent gnat

Ownerboot is building coreboot specific buildstack by patching older version build stack to conform with newer host buildstack, but I expect this strategy will fail later on when NixOS' buildstack deprecating rules will hit again, if I understand well.

  https://git.sr.ht/~amjoseph/ownerboot/tree/aa61ed1bd20ab415d678003f23834d31cd620457/item/src/coreboot-toolchain

Edit: but yet again, ownerboot does not need gnat for supported platforms, since it disables libgfxinit in coreboot configs for supported platforms. Example: https://git.sr.ht/~amjoseph/ownerboot/tree/aa61ed1bd20ab415d678003f23834d31cd620457/item/src/platform/kgpe/coreboot.config#L431

Note that coreboot buildstack builds gnat support for its own buildstack only if gnat is exposed from host buildstack to bootstrap it. A board requiring libgfxinit in coreboot config will fail later on. For example, one wanting to use qemu q35 coreboot will need gnat to bootstrap coreboot's version buildstack to build qemu coreboot firmware.
