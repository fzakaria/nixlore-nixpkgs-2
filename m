From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Tue, 08 Feb 2022 08:50:58 +0000
Message-ID: <158089.c1032359343@nixpkgs.nixlore.dev>
In-Reply-To: <158089@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#issuecomment-1032359343
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling aarch64 from x86_64:
```
$ nix-build -A pkgsCross.aarch64-multiplatform.k3s
...
go build -trimpath "-buildmode=pie"  -tags "seccomp" -ldflags "-X main.gitCommit= -X main.version=1.1.0 " -o runc .
go build github.com/opencontainers/runc/libcontainer/nsenter: build constraints exclude all Go files in /build/source/libcontainer/nsenter

# runc fails to compile, so k3s doesn't get a chance
```
So since runc can't cross-compile right now, it doesn't get to k3s. There's not really a point in k3s cross compiling if runc doesn't anyway, so I'm fine punting on figuring this one out.

On an aarch64 host (an ec2 aarch64 nixos machine):
```
$ nix-build -A k3s

$ sudo ./result/bin/k3s server
<starts up>

$ nix-build -A nixosTests.k3s-single-node
Could not access KVM kernel module # thanks ec2
```
Anyway, it builds and runs on aarch64 now, so that's good enough for me, even if I can't run the tests to verify they're happy.

All that's left is moving over my own machines.
