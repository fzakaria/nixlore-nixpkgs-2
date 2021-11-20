From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Sat, 20 Nov 2021 06:47:02 +0000
Message-ID: <145506.c974605038@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974605038
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I don't know why I didn't think about it when reviewing initially)

On an RK3399 system, I was able to produce bad results only under stress. Stressors included:

 - Running `memtester`
 - Running a nix eval
 - Running a zfs scrub

Either at once, or even (less reliably) independently. `nix eval` issues would generally fail with random impossible errors (non-sensical missing argument to callPackage). `memtester` issues were self-explanatory. ZFS issues were generally hangs in the kernel ZFS implementation. Add some infrequent misc. segfaults and weird crashes under stress.

So maybe run a nixos system nix eval in a loop and run memtester in a loop for a while? I generally could crash that specific platform reliably in a few minutes. So probably a successful 20-30 minutes run could be a good indicator?
