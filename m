From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: reintroduce patch disabling `SEEK_HOLE` in `cp` for darwin x86_64
Date: Wed, 13 Jul 2022 09:12:31 +0000
Message-ID: <179109.c1182971641@nixpkgs.nixlore.dev>
In-Reply-To: <179109@nixpkgs.nixlore.dev>
References: <179109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179109#issuecomment-1182971641
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are seeing this on 12.3 as well; oddly enough not on a 12.4 machine and only on x86_64.

A much more serious implication of this though is that apparently _any_ SEEK_HOLE call would be problematic. `ls` from the same coreutils 9.1 derivation also returns a smaller "actual" file size. 

For us we see an odd initial 8mb of zeros, for a 22mb file, and `ls` reporting an "actual" size of only 14mb; yet the file is most definitely _not_ having an 8mb hole.

Thus any tool that does any form of reading/writing/copying with SEEK_HOLE on those machines seems to be running the risk of silently corrupting data.

@risicle is in your macOS setup, qemu and/or zfs somehow involved?
