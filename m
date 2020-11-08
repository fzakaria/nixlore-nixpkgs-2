From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Sun, 08 Nov 2020 17:14:14 +0000
Message-ID: <100799.c723638972@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-723638972
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that during boot the init bash script read `/etc/ld-nix.so.preload` that was leftover from the previous boot, even though the system I was booting was _not_ supposed to have that file. And that made `bash` segfault. So this prevented me from booting any system at all, except the one that actually expected `/etc/ld-nix.so.preload` to be there. But that one had plenty of other segfaults everywhere, because my userspace programs are from nixpkgs-unstable (currently glibc 2.32), whereas my system was on nixos-20.09 (currently glibc 2.31).
