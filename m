From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 18:04:03 +0000
Message-ID: <225191.c1509034061@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1509034061
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When the old GNAT 6 setup was used, it never was able to fully bootstrap for me. It always broke when it tried to bootstrap GCC 8/9.
> Yeah, I remember this too. It was pretty bad. Nixpkgs still had gnat6 when I first started using it to build coreboot, but I remember a lot of painful battles fought with it. Enabling langAda (which is off by default) means building two interlocking bootstrap chains (gcc and gnat at each step).

It was very bad. It made using gnat for anything but Coreboot impossible. Which is why I replaced that entire mess with what I believed to be, at the time, a simpler bootstrap chain: go straight from gnat 11 onwards. Sure, you still had to potentially bootstrap several GCCs, but that, at least, was one of those "we know it works" setups. Then it broke Coreboot (along with several other projects), and I had no idea precisely how to resolve the problem.
