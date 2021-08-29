From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-wide `localSystem.gcc.arch` and nondeterminism
Date: Sun, 29 Aug 2021 15:33:14 +0000
Message-ID: <136072.c907812205@nixpkgs.nixlore.dev>
In-Reply-To: <136072@nixpkgs.nixlore.dev>
References: <136072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136072#issuecomment-907812205
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the bug here is relying on the output of fontforge in fixed-output derivations. Hacking with what flags we pass to gcc is the wrong place to fix this imo. In particular, currently the system controlling -march is quite simple, and introduction exceptions ("Maybe it makes sense to enable propagation of localSystem.gcc.arch into gcc's -march=${localSystem.gcc.arch} only for derivations like tensorflow or clickhouse which are designed for modern CPUs and disable it by default ?") is not going into the right direction I think.
