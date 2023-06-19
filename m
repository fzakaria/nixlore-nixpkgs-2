From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Mon, 19 Jun 2023 15:20:26 +0000
Message-ID: <216531.c1597373423@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1597373423
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error (with a different filename)

```
nft.conf:111:7-13: Error: Could not process rule: No such file or directory
chain ingress {
      ^^^^^^^
```

on aaef163eac75c2ac7f882c1fae4e0c08aa18d186. Unfortunately, it seems strace-ing the `nft --check --file` is difficult with the `LD_PRELOAD` (`strace: fcntl(512, F_GETFD): Bad file descriptor`), so I can't tell which file is missing.

**Update**: @Mic92 pointed out that the kernel might return `ENOENT` (which maps to the above error message) in cases where there is no file involved. Removing the `device` specifier from the hook fixes the issue:

```nix
networking.nftables.preCheckRuleset = ''
  sed -i '/^\s*type.*device/d' ruleset.conf
'';
```
