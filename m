From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs auto migrations
Date: Tue, 31 Aug 2021 12:13:10 +0000
Message-ID: <136261.c909179801@nixpkgs.nixlore.dev>
In-Reply-To: <136261@nixpkgs.nixlore.dev>
References: <136261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136261#issuecomment-909179801
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick test:
```
cd /path/to/nixpkgs/
git checkout d385065f705d10ce7738ae4f025fa8a142d3a26c # Nixpkgs with IPFS version 0.6.0
nix-build -A ipfs
IPFS_PATH=/tmp/ipfs result/bin/ipfs init
git checkout 63cb9f2f8ef8f44eb5dd43aed21bc98dfd852c1f # Latest master at the time of writing
nix-build -A ipfs-migrator
IPFS_PATH=/tmp/ipfs result/bin/fs-repo-migrations
```
See prompt
```
Found fs-repo version 10 at /tmp/ipfs
Do you want to upgrade this to version 11? [y/n]
```
Run
```
IPFS_PATH=/tmp/ipfs result/bin/fs-repo-migrations -y
```
See that it succeeds:
```
Found fs-repo version 10 at /tmp/ipfs
===> Running migration 10 to 11...
applying 10-to-11 repo migration
  - opening datastore at "/tmp/ipfs"
> Upgrading pinning to use datastore
  - importing from ipld pinner
  - converted 2 pins from ipld storage into datastore
updated version file
===> Migration 10 to 11 succeeded!
```
Cleanup:
```
rm -rf /tmp/ipfs
```
It is theoretically possible, that fs-repo-migrations changes the behaviour when not running in a TTY to not require the -y but I doubt that and I didn't test it.
