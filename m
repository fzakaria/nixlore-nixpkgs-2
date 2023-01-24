From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Tue, 24 Jan 2023 02:20:47 +0000
Message-ID: <211673.c1401315398@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#issuecomment-1401315398
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I had a read.

It seems that yes, TF-A (ARM Trusted Firmware, ATF) somewhat expects to assemble the final image by default.

One of the example make target is `mrvl_flash`, found here:

 - https://github.com/ARM-software/arm-trusted-firmware/blob/5a53c6c6679e189eda7233232570958263332883/plat/marvell/armada/common/marvell_common.mk#L98-L99

Which in turn is assembled here:

 - https://github.com/ARM-software/arm-trusted-firmware/blob/5a53c6c6679e189eda7233232570958263332883/plat/marvell/armada/a3k/common/a3700_common.mk#L192-L227

It seems though that this is largely the traditional way this is assembled. Doing the assembly out of the TF-A build is still an option. Though I wouldn't be able to say if it would end-up easier or worse.

I don't have much more time to spend figuring out the proper way forward, but at the very least that location is where the actual build is happening. 

Relatedly, the documentation is found here:

 - https://github.com/ARM-software/arm-trusted-firmware/blob/5a53c6c6679e189eda7233232570958263332883/docs/plat/marvell/armada/build.rst
