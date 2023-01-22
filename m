From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dgraph-alpha.service is broken
Date: Sun, 22 Jan 2023 16:04:48 +0000
Message-ID: <210746.c1399530998@nixpkgs.nixlore.dev>
In-Reply-To: <210746@nixpkgs.nixlore.dev>
References: <210746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210746#issuecomment-1399530998
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I tried to upgrade to v22.0.2, but the build failed due to a dependency:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/65ah74r0hqzajr6cp0z9wswap4xcykn5-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./dgraph
vendor/golang.org/x/sys/unix/syscall.go:83:16: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/syscall_linux.go:2255:9: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
vendor/golang.org/x/sys/unix/syscall_unix.go:118:7: unsafe.Slice requires go1.17 or later (-lang was set to go1.16; check go.mod)
```

I'm a bit confused, because [go.mod](https://github.com/dgraph-io/dgraph/blob/release/v22.0.2/go.mod) lists `golang.org/x/sys v0.0.0-20221010170243-090e33056c14`, but https://deps.dev/go/golang.org%2Fx%2Fsys/v0.4.0/versions does not list that version.

Also buildGoModule should use go1.19 - where does the go1.16 come from?
I didn't work with buildGoModule before. So sorry, if I'm asking obvious things. ;)

Have you any ideas what's going on here?
