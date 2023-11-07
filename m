From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Tue, 07 Nov 2023 09:50:23 +0000
Message-ID: <199024.c1798158989@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1798158989
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the reason why i believe so, is that if you attach a debugger, it segfault in glibs while trying to resolve the "Xf86PixmapFree" symbol, or something along those lines. it also segfaults not in nvidia or xorg, but inside glibc. the interesting bit is that if you look at  the backtrace its Xorg -> nvidia -> glibc. I also tried performming a full binary load, ie disabling lazy loading but that didnt helo either.
