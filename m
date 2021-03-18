From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_15: 1.15.8 -> 1.15.10, go_1_16: 1.16 -> 1.16.2
Date: Thu, 18 Mar 2021 17:27:04 +0000
Message-ID: <115962.c802145277@nixpkgs.nixlore.dev>
In-Reply-To: <115962@nixpkgs.nixlore.dev>
References: <115962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115962#issuecomment-802145277
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure, but it seems this might have broken my `crossSystem.config = "x86_64-linux-musl"` builds:

```
...
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
Building Go cmd/dist using /nix/store/zqxddsxd8966icxc5x3iaz6py941r3h1-go-bootstrap/share/go. (go1.16 linux/amd64)
Building Go toolchain1 using /nix/store/zqxddsxd8966icxc5x3iaz6py941r3h1-go-bootstrap/share/go.
Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
Building Go toolchain2 using go_bootstrap and Go toolchain1.
Building Go toolchain3 using go_bootstrap and Go toolchain2.
Building packages and commands for linux/amd64.
---
Installed Go for linux/amd64 in /build/go
Installed commands in /build/go/bin

The binaries expect /build/go to be copied or moved to /nix/store/7wxa60hfzvjsg9nsgndbfkjgmsp1cga6-go-1.16.2-x86_64-linux-musl/share/go
@nix { "action": "setPhase", "phase": "installPhase" }
installing
mv: missing destination file operand after 'bin'
Try 'mv --help' for more information.
```
