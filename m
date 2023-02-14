From: "tyler274" <tyler274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: limit build cores
Date: Tue, 14 Feb 2023 20:34:33 +0000
Message-ID: <216363.c1430340478@nixpkgs.nixlore.dev>
In-Reply-To: <216363@nixpkgs.nixlore.dev>
References: <216363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216363#issuecomment-1430340478
X-GitHub-Login: tyler274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found using the LLVM15 stdenv to build webkitgtk in an override to to make things a lot better all around, much better build times. I think it was sub 20 minutes last time I built, but would need to rebench. It was over an hour before hand with 32 cores + zram with 64GB of RAM, and not much better with 128GB.

IIRC forcing the stdenv override to use the mold linker made things even faster, <15 minutes, but there were errors during the tests.
