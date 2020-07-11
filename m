From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: v2020.04 -> v2020.07
Date: Sat, 11 Jul 2020 18:38:49 +0000
Message-ID: <92501.c657109374@nixpkgs.nixlore.dev>
In-Reply-To: <92501@nixpkgs.nixlore.dev>
References: <92501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92501#issuecomment-657109374
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables are now loaded from the SPI flash on the RockPro64. This will cause the variables from the original vendor U-Boot to be loaded, likely preventing the board from booting due to the offsets leaving too little space for the kernel. Running `env defaults -a; saveenv` on the U-Boot command line should fix the problem.
