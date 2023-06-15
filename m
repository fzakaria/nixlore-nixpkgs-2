From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64-linux: declare it an n32 ABI target
Date: Thu, 15 Jun 2023 03:17:30 +0000
Message-ID: <237815.r1480601740@nixpkgs.nixlore.dev>
In-Reply-To: <237815@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815#pullrequestreview-1480601740
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't do this!

The n32 ABI is great for routers or machines with less than 4gb of RAM, but -- like the other two popular ILP32 ABIs (`aarch64_ilp32` and the `x86` `x32` ABI) probably shouldn't be the default for any architecture.

Also, in the MIPS case, right now there are two pain points:

- `boost-context` does not support n32 yet
  - it needs to know the entire processor context state, including local variables on the stack, so it can save/restore a thread.  This requires hand-written assembler for every ABI, and nobody's done this for n32 yet.
  - this means you can't run Nix itself on n32
- Rust doesn't support n32 yet

I'm working on both of these myself, but it's a low-priority task.  My routers actually run a mixed abin32/abi64 userspace, where everything that uses Rust or boost-context is built for abi64 and the rest is abin32.

Fortunately as part of my work on #235230 I discovered a way to trick *both* Nix *and* gnu-config into letting the user specify the ABI without needing two hyphens:

- `mips64el-linux` (abi64)
- `mips64el-linuxabin32` (abin32)

```
$ config.sub mips64el-linuxabin32
mips64el-unknown-linux-gnuabin32

$ config.sub mips64el-linux
mips64el-unknown-linux-gnu
```

As soon as I finish #235230 (hopefully this week) I will submit a PR to Nix so it understands that the "double" `*-linuxabin32` means "I want the n32 ABI".
