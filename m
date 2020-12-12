From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system instability after updating systems
Date: Sat, 12 Dec 2020 23:26:41 +0000
Message-ID: <106791.c743919636@nixpkgs.nixlore.dev>
In-Reply-To: <106791@nixpkgs.nixlore.dev>
References: <106791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106791#issuecomment-743919636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure if this is related but nixUnstable just segfaulted on another machine
```
[  997.000597] nix[20191]: segfault at 7fe4ec021000 ip 00007fe522b24d40 sp 00007fe4bd885dd0 error 4 in libgc.so.1.4.3[7fe522b1d000+1b000]
[  997.000607] Code: 83 ec 08 48 85 f6 74 3d 48 83 ed 08 48 39 eb 77 34 48 8b 05 ea e1 01 00 4c 8b 20 48 8b 05 f0 e1 01 00 4c 8b 28 0f 1f 44 0
0 00 <48> 8b 3b 4c 39 e7 72 0a 4c 39 ef 73 05 e8 4e fd ff ff 48 83 c3 08
```
```
[nix-shell:~/proj/nixfiles]$ nix build --experimental-features nix-command -f . deploy.all
[203.6 MiB DL]Segmentation fault (core dumped)

[nix-shell:~/proj/nixfiles]$ nix build --experimental-features nix-command -f . deploy.all
Segmentation fault (core dumped)

[nix-shell:~/proj/nixfiles]$
```
How to (probably) reproduce:
```
nix build -f https://github.com/nixos/nixpkgs/archive/889638221cb6ca61468b2681830c57e8a80d1b26.tar.gz nixUnstable
result/bin/nix build --experimental-features nix-command -f https://git.petabyte.dev/petabyteboy/nixfiles/archive/2f8dc9c3090bee76986e305855688780174db61e.tar.gz deploy.x86_64-linux
```
CC @edolstra
