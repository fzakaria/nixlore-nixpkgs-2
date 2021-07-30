From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] installer images: Add available modules to stage-1 on ARM platforms
Date: Fri, 30 Jul 2021 15:19:23 +0000
Message-ID: <121720.c889963863@nixpkgs.nixlore.dev>
In-Reply-To: <121720@nixpkgs.nixlore.dev>
References: <121720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121720#issuecomment-889963863
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables `ARM_LPAE` on `armv7l`, which has the unfortunate side effect of [disabling support for the Cortex-A5, A8, and A9 processors](https://github.com/torvalds/linux/blob/v5.13/arch/arm/mm/proc-v7.S#L668). In my case, this prevents the standard NixOS kernel from booting on the Beaglebone boards (TI AM335x).

There's no explanation given in this PR, but was this was done to support 32-bit kernels on the RPi 4?
