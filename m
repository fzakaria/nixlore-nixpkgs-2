From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: canExecute does not understand lib.systems.architectures.inferiors
Date: Fri, 10 Mar 2023 09:32:47 +0000
Message-ID: <220457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220457
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, `platform1.canExecute platform2` only checks `platform1.parsed.cpu` against `platform2.parsed.cpu`.  It ignores `platform.gcc.arch`, which controls the use of instructions like sse3, sse4, avx, avx2, avx512, and AES -- as well as some much more mundane instructions like CRC and POPCOUNT.  If you try to execute code that uses these instructions on a CPU which doesn't support them, you'll get a `SIGILL`.

The partial ordering of architectures and support for all these features is (mostly) already in `lib/systems/architectures.nix` as the `inferiors` attribute.  We need to use it.

I will implement this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220457
