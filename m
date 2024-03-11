From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 11 Mar 2024 16:19:15 +0000
Message-ID: <248547.c1988837956@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1988837956
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does not
solve the problem where LD_LIBRARY_PATH behaves differently between Mac and
Linux.

I primarily use MacOS, but IMO this issue should just focus on Linux/ld.so.

> the behaviors of `LD_LIBRARY_PATH` are still different between macOS and Linux.

From what I can tell it doesnt look like mach_o uses LD_LIBRARY_PATH or LD_PRELOAD, but instead DYLD_LIBRARY_PATH. MacOS already had a couple of things named FALLBACK, but I domt think they'd behave equivelently to LD_FALLBACK. Theres a good article [here](https://jon-gabilondo-angulo-7635.medium.com/how-to-inject-code-into-mach-o-apps-part-i-17ed375f736e) that talks about the load process. It is pretty different from ELF.
