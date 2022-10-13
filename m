From: "klarkc" <klarkc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Thu, 13 Oct 2022 14:27:23 +0000
Message-ID: <89380.c1277703102@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1277703102
X-GitHub-Login: klarkc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add my point of view here, I've been heavily using [btrfs](https://btrfs.wiki.kernel.org/index.php/Main_Page) with [bees](https://github.com/Zygo/bees) with relative success for a year. This is the result of [compsize](https://github.com/kilobyte/compsize) on my nix folder:

```bash
[root@ssdinarch /]# compsize /nix/
Processed 3409979 files, 1107908 regular extents (1967786 refs), 1853709 inline.
Type       Perc     Disk Usage   Uncompressed Referenced
TOTAL       83%       52G          63G          76G
none       100%       49G          49G          57G
zlib        22%      3.0G          13G          18G
```

In my scenario, bees is managed by systemd, so I can limit the resource usage and - because bees does not care about the filesystem (it works at the block level) - it's almost impossible to have an issue in a immutable structure like nix.

I would recommend to integrate nix with btrfs instead of creating a custom application-layer solution, maybe nix would have some intermediary layer to specify the dedup solution to be used in the host, and with that settings in place - optimize the data allocation process.
