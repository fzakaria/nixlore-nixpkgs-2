From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Thu, 31 Dec 2020 09:42:48 +0000
Message-ID: <107688.c752904970@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-752904970
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix already has a "reserved" file it's supposed(?) to delete in these circumstances -- `/nix/var/nix/db/reserved` (obviously doesn't help in the ZFS / other CoW fs case(s)).

```
$ doas cat /nix/var/nix/db/reserved | hexdump -C
00000000  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
*
00800000
```
