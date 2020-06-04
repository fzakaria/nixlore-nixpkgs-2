From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Thu, 04 Jun 2020 20:54:01 +0000
Message-ID: <89380.c639110772@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-639110772
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I used tar as an approximation of NAR, just because I don't know how to make a `.nar` locally -- I don't expect there to be any difference in deduplication efficiency between .tar and .nar.

```
nix-store --export /nix/store/fbd9sr5lx1r5r9w3cl4d5p5hgwbhk9jj-hello-2.10 > hello.nar
```

> Why might NAR be better dedupable?

iirc NAR does not store time stamps, so diffs will be smaller and it has a defined ordering of files while tar stores files in the order they are passed.

> Yes, the main difference between zsync and the git-style content-addressable deduplication tools is that with zsync, one needs to identify a "matching" local file to compare against. Bup and similar tools do not need that (they can fetch just the missing blocks). In turn `zsync` requires a simpler protocol (essentially HTTP Range requests with keepalive) instead of a `git clone`-like protocol.

You still need a way to identify the locally available blocks and the missing blocks. Borgbackup does this by keeping track of all the blocks in the archive and everytime it would write a new block to the archive it compares whether this block is there. When using this method for distribution, you get something like BitTorrent or IPFS. See also https://github.com/NixOS/nix/issues/3260 for a similar discussion.

> I don't quite understand this point. How does Why is "designed for deduplication during backup" different from deduping the local nix store?

For backups you have a backup once and then only store the diffs. Your goal is efficiency in storage and transfer. You accept some latency when retrieving files from the backup, because you don't do this often and you work with the current copy of the file on your disk.
For the nix store, you might have different realizations of a single derivation and it is not trivial for the system to decide which one should be kept and which one should be deduplicated. But resolving block-based deduplication that sits on top of the file-layer is slow as it has to reconstruct the file on-the-fly, so this is a performance-critical decision. File-based deduplication, which does not carry this penalty, is already available by hard-linking identical files in the store. (`nix-store --optimise`)

btw: this discussion rather belongs to https://github.com/NixOS/nix/ than nixpkgs.
