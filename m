From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Thu, 13 Apr 2023 16:25:31 +0000
Message-ID: <225191.c1507252497@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1507252497
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ethindp 

> My fix for this significantly reduced the convoluted mess of that process, though I now see that it broke things.

I'm sorry, getting hands on NixOS here myself. What happened, what broke and why gnat6 got dropped is a mystery to me still today from what I understand of NixOS.


What Heads would want, here, is to create a reproducible docker image to use current Make buildsystem which requires gnat6 (and older build toolchain) to bootstrap musl-cross-make's gcc (old but we don't really care until we do per newer tools requirement) and to bootstrap coreboot's version buildstack. From current experience, there is no problem doing that from older buildstack, the problem is the other way around. If one pops a debian-10 docker today, with its own latest make, awk (those two were problematic back then and required patches to build local make and local awk), then it would be possible to build coreboot 4.11 buildstack from gnat6 provided there. If make and awk (2+) were there, all other newer coreboot buildstacks could be built with older ones. So if NixOS provides gnat6, gnat6 should be able to build coreboot 4.11+ buildstack and current pinned musl-cross-make used to build every other modules.

As I understand it, gnat6 could also be used to build newer gnat under NixOS. But I might miss something here. I that your concern?
