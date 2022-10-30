From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Sun, 30 Oct 2022 16:20:10 +0000
Message-ID: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nix 2.3 the default for max-jobs is 1. See [2.3 release notes](https://github.com/NixOS/nix/blob/7c90552879da4d1df99b50c85e94201981e60123/doc/manual/src/release-notes/rl-2.3.md).

Our nix-daemon module defaults to `auto` instead of 1 which will use the number of CPU cores.

Defaulting to auto will often lead to OOMs on systems with many cores. A 32 core system will run 32 jobs, each of which will use up to 32 cores. If most of those 32 jobs are compiling large C++ projects you can end up with hundreds of C++ compilers running.

https://github.com/NixOS/nix/blob/927234cfb26305d9da2b3d15721ed3e76baf3b33/src/libstore/globals.hh#L116-L127

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198668
