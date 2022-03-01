From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Tue, 01 Mar 2022 10:19:25 +0000
Message-ID: <156858.c1055267949@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1055267949
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reading all of this and the question keeps getting louder: where are things heading? Is there upstream appetite in systemd/logind or further moving away or avoiding from polkit? What if systemd's behavior were more easily controlled at runtime? wlroot's support for non-logind backends seems to indicate there's support for... avoiding certain components, maybe there's other efforts around this area?

It just feels like there might be a few options that involve some work outside NixOS that would give us better choices, and the wlroots ecosystem seems to move fast, and systemd can move fast on things too.

Having wrapped my head around the implications of package splits via `nixpkgs.config` while debugging why a good chunk of users were still having to rebuild things like webkit on top of nixos-unstable... I find it hard to imagine building two copies of everything that builds against systemd.

Also, can we explicitly list out the benefits of achieving polkit-less "server" builds vs just splitting off `pkexec`? I'm no fan of security critical sofware written in C, don't get me wrong and I think it also pulls in spidermonkey, but I'm a bit more jaded about the idea than when I first read the initial description (which still seems like a good ambition in the long-term, short of some sort of polkit rewrite in some other language :crab:)
