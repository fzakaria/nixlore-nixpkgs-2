From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] gatling: fix undefined reference to 'crypt'
Date: Wed, 30 Nov 2022 23:04:44 +0000
Message-ID: <203751.c1332851003@nixpkgs.nixlore.dev>
In-Reply-To: <203751@nixpkgs.nixlore.dev>
References: <203751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203751#issuecomment-1332851003
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dang.  This works on master and I really wouldn't have expected something to fail on release-22.11 due to the recent-ness of the branching, but unfortunately I can reproduce.

Is there any good guide to debugging things?  When running with `gdb` it (of course) lacks debug symbols.  Setting `dontStrip = true` and using `enableDebugging <derivation>` doesn't seem to help in this case.  Is there a way to build a whole closure with debug symbols in an easy way?
