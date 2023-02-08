From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: don't build tests on 32-bit platforms
Date: Wed, 08 Feb 2023 01:26:34 +0000
Message-ID: <215050.c1421780137@nixpkgs.nixlore.dev>
In-Reply-To: <215050@nixpkgs.nixlore.dev>
References: <215050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215050#issuecomment-1421780137
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error is confusing, maybe something is happening with my filesystem.
```
> ninja: error: rebuilding 'build.ninja': stat(/nix/store/89jmsqpshrjgdqqkapwlka7k00ssiwwz-coreutils-9.1/bin/coreutils): Value too large for defined data type
```

Is ninja trying to store inode numbers in u32?
```
stat /nix/store/89jmsqpshrjgdqqkapwlka7k00ssiwwz-coreutils-9.1/bin/coreutils
  File: /nix/store/89jmsqpshrjgdqqkapwlka7k00ssiwwz-coreutils-9.1/bin/coreutils
  Size: 1708960         Blocks: 3344       IO Block: 4096   regular file
Device: 254,17  Inode: 8741222941  Links: 2
Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-02-07 02:31:06.761542706 +0000
Modify: 1970-01-01 00:00:01.000000000 +0000
Change: 2023-02-07 02:23:05.835925904 +0000
 Birth: 2023-02-07 02:23:05.743926360 +0000
```

Ah, `pkgsi686Linux`, I see what's going on.
