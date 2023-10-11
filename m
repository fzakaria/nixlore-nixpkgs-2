From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 11 Oct 2023 02:03:36 +0000
Message-ID: <225191.c1756618588@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1756618588
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like I'm still missing answers to some important questions here.
>  [...]
> 2. > @tlaurion has anybody tried backporting the libgfxinit (the only gnat-using part of coreboot) from a recent coreboot back to 4.11? Since it's written in a completely different language (Ada) than the rest of coreboot (C) the interfaces should be well-defined.

Interestingly, it happens I went into the rabbit hole with OwnerBoot.

I am using the coreboot-toolchain 4.16 with coreboot 4.9 (worse than 4.11 arguably) as this is the ownerboot tree (https://git.sr.ht/~amjoseph/ownerboot/).

Basically, for my X230, I encountered many toolchain issues indeed and it was not super hard to fix but quite annoying to use intuition to guess "oh this is a new warning, let's silence it here, let's do that, etc." or read next commits to find out about a new GCC breakage for GNAT (or even GCC!).

So I can confirm it is possible to get:
```
FMAP REGION: FALLBACK
Name                           Offset     Type           Size   Comp
cbfs master header             0x0        cbfs header        32 none
fallback/romstage              0x80       stage           73588 none
fallback/ramstage              0x12080    stage          102052 none
config                         0x2af80    raw               566 none
revision                       0x2b200    raw               570 none
vbt.bin                        0x2b480    raw              1433 LZMA (4281 decompressed)
cmos_layout.bin                0x2ba80    cmos_layout      1804 none
fallback/postcar               0x2c200    stage           15644 none
fallback/dsdt.aml              0x2ff80    raw             13778 none
(empty)                        0x335c0    null          1883672 none
bootblock                      0x1ff400   bootblock        1968 none
FMAP REGION: NORMAL
Name                           Offset     Type           Size   Comp
cbfs master header             0x0        cbfs header        32 none
fallback/romstage              0x80       stage           73588 none
fallback/ramstage              0x12080    stage          102052 none
config                         0x2af80    raw               566 none
revision                       0x2b200    raw               570 none
vbt.bin                        0x2b480    raw              1433 LZMA (4281 decompressed)
cmos_layout.bin                0x2ba80    cmos_layout      1804 none
fallback/postcar               0x2c200    stage           15644 none
fallback/dsdt.aml              0x2ff80    raw             13778 none
(empty)                        0x335c0    null          1885716 none
installing
```

Of course, it fails for unrelated reason I believe:
```
E: Image is missing 'COREBOOT' region
E: Could not add [/nix/store/a22y44d8p7pzv93kjgl5by0hv6fwn2a4-linux-x86_64-unknown-linux-gnu-5.10.148/bzImage, 7506985 bytes (7331 KB)@0x0]; too big?
E: Failed to add '/nix/store/a22y44d8p7pzv93kjgl5by0hv6fwn2a4-linux-x86_64-unknown-linux-gnu-5.10.148/bzImage' into ROM image.
```

Maybe, I will get somewhere on a future nerdsnipe in some oceansprint.org with some fellows who are interested into better coreboot in nixpkgs.

As a matter of fact, I believe it is very possible to use libgfxinit + libhwbase on older coreboot with newer coreboot-toolchain (4.16), I think we can go further, but I will let this to the next one, the only reason I went for 4.16 is that glibc changed the fact that minimum stack size was a constant, and it created serious issues with GCC 8.3.0.
