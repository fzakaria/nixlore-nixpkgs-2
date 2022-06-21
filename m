From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyside2: 5.15.2 -> 5.15.5
Date: Tue, 21 Jun 2022 06:26:21 +0000
Message-ID: <178318.c1161316870@nixpkgs.nixlore.dev>
In-Reply-To: <178318@nixpkgs.nixlore.dev>
References: <178318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178318#issuecomment-1161316870
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

johnnycanencrypt (needed for tumpa) was already [failing before](https://hydra.nixos.org/eval/1766227?filter=johnnyca&compare=1766181&full=), so this PR would not make it worse (but of course it would be nice to fix it).

```
...
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing maturinBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/0ldkj6mklr9r8fml6927akjdl3zi>
🍹 Building a mixed python/rust project
💥 maturin failed
  Caused by: Cargo metadata failed. Does your crate compile with `cargo build`?
  Caused by: `cargo metadata` exited with an error: error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
If you want to try to generate the lock file without accessing the network, remove the --frozen flag and use --offline instead.
```
