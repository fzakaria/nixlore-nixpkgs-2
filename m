From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxfs in environment.systemPackages does not provide mkfs.xfs(1) in PATH
Date: Thu, 09 Mar 2023 13:29:21 +0000
Message-ID: <168843.c1462073260@nixpkgs.nixlore.dev>
In-Reply-To: <168843@nixpkgs.nixlore.dev>
References: <168843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168843#issuecomment-1462073260
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, I was using a different handler for command not found and wasn't having the issue. Trying [programs.command-not-found](https://github.com/NixOS/nixpkgs/blob/c90c4025bb6e0c4eaf438128a3b2640314b1c58d/nixos/modules/programs/command-not-found/command-not-found.nix) I can reproduce the issue.

This tool seems to pull suggestions from the `programs.sqlite` file in channels, and I can confirm that file (from nixexprs.tar.xz of [this nixos-unstable](https://releases.nixos.org/nixos/unstable/nixos-23.05pre461539.c90c4025bb6)) lists the wrong packages:

```
$ sqlite programs.sqlite
SQLite version 3.40.1 2022-12-28 14:03:47
Enter ".help" for usage hints.
sqlite> .schema
CREATE TABLE Programs (
            name        text not null,
            system      text not null,
            package     text not null,
            primary key (name, system, package)
        );
sqlite> select * from Programs where name = "mkfs.xfs";
mkfs.xfs|aarch64-linux|libxfs
mkfs.xfs|x86_64-linux|libxfs
```

That file seems to be generated [here in nixos-channel-scripts](https://github.com/NixOS/nixos-channel-scripts/blob/035a2d539b318b9ecb73ab4eefb2a7de93aed158/mirror-nixos-branch.pl#L261-L274) using `nix-channel-index`. That is provided by [this file in nix-locate](https://github.com/bennofs/nix-index/blob/master/src/bin/nix-channel-index.rs) from [this line in nixos-channel-scripts](https://github.com/NixOS/nixos-channel-scripts/blob/035a2d539b318b9ecb73ab4eefb2a7de93aed158/flake.nix#L48). Manually running that program also generates a programs.sqlite where mkfs.xfs points to libxfs instead of xfsprogs.

Unfortunately, I'm somewhat stumped by why that program does that, when `nix-locate`, which is part of the same project, gives the correct package.

As author of nix-index, @bennofs can you provide some insight?
