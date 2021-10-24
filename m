From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sun, 24 Oct 2021 09:44:08 +0000
Message-ID: <141959.c950293238@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-950293238
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your version do not build, since SHELL_PATH is executed during build:
```
nix-build -A pkgsCross.aarch64-multiplatform.gitMinimal
...
    CC hashmap.o
    GEN command-list.h
/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash: line 1: /nix/store/z1mid8asz0cnbpdd71h34k1slk9sypnm-bash-5.1-p8-aarch64-unknown-linux-gnu/bin/bash: cannot execute binary file: Exec format error
make: *** [Makefile:2256: command-list.h] Error 126
```

The Git package do not allow to specify build and target shell differently. On non NixOS systems, this doesn't matter, since the absolute paths to a shell is the same between build and target system.
