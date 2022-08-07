From: "azrdev" <azrdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d fails when the disk is full (disk is out of free space)
Date: Sun, 07 Aug 2022 20:22:05 +0000
Message-ID: <107688.c1207478948@nixpkgs.nixlore.dev>
In-Reply-To: <107688@nixpkgs.nixlore.dev>
References: <107688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107688#issuecomment-1207478948
X-GitHub-Login: azrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this bug with `/` (incl the store) on ext4, only the filesystem still has free space, but is out of inodes. The garbage collector refuses to run:

```sh
$ df -h / ; df -hi /
Filesystem                                              Size  Used Avail Use% Mounted on
/dev/disk/by-uuid/3f00b0e5-a26e-4429-aeed-5e4b5e19ca5a   17G   12G  3.8G  76% /
Filesystem                                             Inodes IUsed IFree IUse% Mounted on
/dev/disk/by-uuid/3f00b0e5-a26e-4429-aeed-5e4b5e19ca5a   1.1M  1.1M     0  100% /

$ sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
error: executing SQLite statement 'pragma synchronous = normal': unable to open database file (in '/nix/var/nix/db/db.sqlite')

$ sudo nix-collect-garbage
error: executing SQLite statement 'pragma synchronous = normal': unable to open database file (in '/nix/var/nix/db/db.sqlite')

$ sudo nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/system
error: opening lock file '/nix/var/nix/profiles/system.lock': No space left on device
