From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 02:30:12 +0000
Message-ID: <165355.c1075851280@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075851280
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an option to disable this without recompiling the kernel?

No. `CONFIG_RANDOM_TRUST_CPU` can be disabled with the `random.trust_cpu` cmdarg, but I'm sure you can imagine the bootloader gets to pick what arguments to send you, so an option to disable it isn't so helpful security-wise.

However, my understanding is measured boot measures if the bootloader's source is used, and policy decision can be made onthat.

> As far as I am aware, the kernel already uses this as an entropy source without this being set and this option means that it completely trusts the UEFI random number generator to be not compromised and also be correct which is problematic because it can't be audited.

Not quite. I believe it only uses the bootloader's random seed as a part of the seeding of the RNG if this option is set, and it appears to only take 8 bytes:

```
/*
 * Handle random seed passed by bootloader.
 * If the seed is trustworthy, it would be regarded as hardware RNGs. Otherwise
 * it would be regarded as device data.
 * The decision is controlled by CONFIG_RANDOM_TRUST_BOOTLOADER.
 */
void add_bootloader_randomness(const void *buf, size_t size)
{
	if (IS_ENABLED(CONFIG_RANDOM_TRUST_BOOTLOADER))
		add_hwgenerator_randomness(buf, size, size * 8);
```
https://git.kernel.org/pub/scm/linux/kernel/git/crng/random.git/tree/drivers/char/random.c#n1145


> I would actually advocate for the opposite options to be set -- we should explicitly not trust any unauditable random source.

This is used as part of the generation of the initial state, and I don't think it is an exclusive source. With the exception of software bugs in the bootloader, can you imagine a scenario where this can go badly? I have a hard time imagining a case where it is worse than useless where an attacker isn't already extremely privileged to the point the RNG doesn't matter.
