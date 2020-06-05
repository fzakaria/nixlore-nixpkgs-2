From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Fri, 05 Jun 2020 14:06:06 +0000
Message-ID: <89380.c639512120@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-639512120
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another measurement:

I have now deduped the 900 GB `/nix/store` of my `static-haskell-nix-ci` build server.

bup stores it in 95 GB, thus making a 10x reduction for that use case.

```
[root@hetzner:~]# BUP_DIR=bup-nix-store-test command time bup index --update --one-file-system /nix/store/ && BUP_DIR=bup-nix-store-test command time bup save --name=nix-store /nix/store/
Indexing: 29021189, done (629 paths/s).
4947.53user 1121.11system 12:48:19elapsed 13%CPU (0avgtext+0avgdata 9468616maxresident)k
146987816inputs+8297848outputs (46major+2549093minor)pagefaults 0swaps
Reading index: 29021189, done.
bloom: creating from 1 file (200000 objects).
bloom: adding 1 file (200000 objects).
Saving: 1.73% (15544884/900216921k, 525605/29021189 files) 39h14m 6000k/s
...
Saving: 100.00% (900216921/900216921k, 29021189/29021189 files), done.
bloom: adding 1 file (53509 objects).
30147.51user 3439.65system 44:44:57elapsed 20%CPU (0avgtext+0avgdata 12469576maxresident)k
2106132576inputs+252400608outputs (454817major+27708318minor)pagefaults 0swaps
```

It took 44 hours (thus around 6 MB/s, as shown). Note this is backup of the all individual files inside all store paths, not per-package archives (so, not .nar or .tar).
