From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Sat, 16 Dec 2023 15:34:16 +0000
Message-ID: <241989.c1858844823@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1858844823
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whew, it's been a while, but I'm able to work on this now.

I've realized we probably shouldn't package the vst2 sdk. The reason is that the maker of vst2, Steinberg, has discontinued it, and part of the vst2 license agreement states that you can't use it to make new things or distribute it after they discontinue it. Adding it as a package to nixpkgs feels like it's in even further violation of this. It's not used in many places, and usage of the vst2 sdk has died down significantly, but the terms are still there and it's clear Steinberg doesn't want people to keep using it.

Steinberg has graciously turned a blind eye to the fact that archive.org has been hosting a copy of it that a number of linux distros (including us) have been relying on to build stuff. That or they actually don't know about it. Either way, it is still technically not legal for archive.org to distribute this. Adding a package for the vst2 sdk would make it easy to include in development environments and perpetuate this, which could draw attention to the existence of the copy on archive.org and lead to its removal.

Anyway, long story short, I think adding the vst2 sdk as a package would be ill-guided and could risk losing us access to the vst2 sdk in the first place, so I really think we shouldn't package it at all.
