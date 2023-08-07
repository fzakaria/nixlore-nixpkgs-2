From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Mon, 07 Aug 2023 22:26:47 +0000
Message-ID: <227947.c1668654983@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1668654983
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on my ODROID-XU4 and ran into two issues:
* Loads the wrong device tree: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1012269. To temporarily work around this, run `env default -a`. Note that saving the environment with the correct `fdtfile` value doesn't fix this, since it gets updated with the wrong value after loading the environment.
* Ethernet adapter (connected internally over USB) is not detected in Linux. I have experienced this occasionally after a warm reboot, but now it is never detected.

I updated from 2020.04, so these issues may have been around for a while (the first is definitely not new), but I just wanted to report them to inform others.
