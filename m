From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: Fix NetBSD cross build
Date: Mon, 15 May 2023 08:57:53 +0000
Message-ID: <231973.c1547455991@nixpkgs.nixlore.dev>
In-Reply-To: <231973@nixpkgs.nixlore.dev>
References: <231973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231973#issuecomment-1547455991
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The right way is probably to do this in libcpuid/Makefile.am, for the platforms that use `pthread_*` functions in cpuid_main.c (looks like Dragonfly and NetBSD).  Upstream is responsive to BSD fixes, so best thing to do is probably submit a fix there and let them guide us.
