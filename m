From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Thu, 31 Dec 2020 09:44:42 +0000
Message-ID: <107688.c752905292@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-752905292
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice find

https://github.com/NixOS/nix/blob/368a972a38f458b90d4db3c2959b214c3732f720/doc/manual/src/release-notes/rl-1.1.md

```
Nix now reserves some space in /nix/var/nix/db/reserved to ensure that the garbage collector can run successfully if the disk is full. This is necessary because SQLite transactions fail if the disk is full.
```

the code seems to do what it says on the tin.

https://github.com/NixOS/nix/blob/724b7f4fb660212a97ba6482208c299158720c5b/src/libstore/local-store.cc
at line 186.

https://github.com/NixOS/nix/blob/7e44adda46ddfa9c06f9d8a7c64a91bf006cedb9/src/libstore/gc.cc
at line 708.  free the space.

Maybe that not 'enough' space being released? or the fact the filesystem ran out of something else like inodes rather than raw space???

another idea that seems to spring to mind, is a race condition occurring between the reserved file being deleted and another process (maybe logging) instantly overwriting the slack space, especially if /nix shares the space with / or /var/log. This 'race' might be avoid by upping the size of the reserved space... depending on how many processes are waiting to write to disk!
