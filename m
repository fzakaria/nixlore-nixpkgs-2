From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_17 cannot build with -race
Date: Sun, 26 Sep 2021 03:14:28 +0000
Message-ID: <139496.c927221397@nixpkgs.nixlore.dev>
In-Reply-To: <139496@nixpkgs.nixlore.dev>
References: <139496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139496#issuecomment-927221397
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A clue: run `go test -race -x -work .`, which outputs the internal command invocations and doesn't clean up the build working directory. The failing subcommand is:

```
/nix/store/rcqw01kb9cm03bflmh4wacdq34vz8pbv-go-1.17.1/share/go/pkg/tool/linux_amd64/link \
  -o $WORK/b001/go-kdl.test \
  -importcfg $WORK/b001/importcfg.link \
  -installsuffix race \
  -s -w -buildmode=exe \
  -buildid=kUbqCt6d4buqqcMNYSej/RZ5bSWwYAsfH9tMeFZJz/Ac876vAg_vk7sCXnghdE/kUbqCt6d4buqqcMNYSej \
  -race -extld=gcc \
  /home/dave/.cache/go-build/45/4524c6d13a757e61e0dfc2f788bc3409a2c0a9df5310cb0a1f392e05dfbd4b81-d
```

Adding `-linkmode=external` (to force delegating the linking step to gcc) makes the link succeed. My suspicion is that a refactor in 1.17 either broke locating glibc in -linkmode=internal, or the linker is hardcoding LSB-ish search paths somewhere new that the 1.17 derivation isn't patching out.
