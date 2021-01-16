From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: Init at 2021.01
Date: Sat, 16 Jan 2021 18:30:19 +0000
Message-ID: <109423.c761611967@nixpkgs.nixlore.dev>
In-Reply-To: <109423@nixpkgs.nixlore.dev>
References: <109423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109423#issuecomment-761611967
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with this specific problem, but I think that frequency refers to the DRAM frequency. That file is the first stage bootloader (TPL) that does DRAM initialization.

With the Rock64 (RK3328), the U-Boot TPL doesn't work right and the kernel would usually crash before finishing booting, presumably due to memory corruption. I had to use the Rockchip provided binary blob instead. With the RockPro64 (RK3399), the  U-Boot TPL works, but maybe it doesn't for the NanoPC-T4.
