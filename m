From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 03:17:56 +0000
Message-ID: <165355.c1075872409@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075872409
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still isn't clear to me that your concerns hold up for 99% of use cases. I grant that there maybe such scenarios, but I don't believe our default kernel configuration should cater to them. Yes, AMD's RDRAND SNAFU was bad, but the kernel team has addressed it on their own. Regarding a hardware manufacturer compromising an RNG, I quite like what Theodore Ts'o had to say about this:

> ultimately we *have* to trust the general purpose CPU. If the CPU is actively conspiring against you, there really is no hope.

Since cryptography and RNGs are such complex and delicate fields of study, I'm very cautious about reading much into unsubstantiated claims and scary hypotheticals. I'm also inclined to put my faith in the leaders of the field. In this case, Jason Donenfeld who brought this configuration to my attention.

As I mentioned earlier, I don't think an attack is very likely to exist which can meaningfully impact the early boot environment but is also predicated on compromising the RNG in some specific way. That, plus the ability to detect the usage of the data and prohibit it by policy using measured boot, and the ability to disable it and easily recompile the kernel, I'm quite inclined to apply this option.
