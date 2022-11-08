From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some cross-compiled armv7l programs can't get stdout and stderr, causing segfaults
Date: Tue, 08 Nov 2022 03:10:55 +0000
Message-ID: <143791.c1306563155@nixpkgs.nixlore.dev>
In-Reply-To: <143791@nixpkgs.nixlore.dev>
References: <143791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143791#issuecomment-1306563155
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not stale.

I'm still having this issue with `zfs`. I ran a (somewhat arduous) bisect and found that b3640e024f01453b3c4f720135dc6cff529da8ab from https://github.com/NixOS/nixpkgs/pull/103183 introduced the issue. Maybe @expipiplus1 or @bgamari can help us.

---

To verify the bisect and build at b3640e024f01453b3c4f720135dc6cff529da8ab (broken) or its parent 15b3bc33064eeb0cba743cad585c829b6694669c (working), you will need to fix a few build errors:

```
git checkout 77c177ebe197a9de3d2a397997d70fa13d12aab4 -- pkgs/development/libraries/fribidi/default.nix
git cherry-pick --no-commit 1a65c5df5f98a63d103977384cdbe12a80379906
```

The `cherry-pick` will merge conflict in `pkgs/development/interpreters/python/cpython/default.nix`. Resolve it by **removing** this expression:

```nix
optionals (isPy37 || isPy38) [
  # Backport a fix for ctypes.util.find_library.
  ./3.7/find_library.patch
]
```

You can build `pkgsCross.armv7l-hf-multiplatform.zfs` and run `zfs --version` (or seemingly any other `zfs` command) to test. You can add `armv7l-linux` to `boot.binfmt.emulatedSystems` to run the binary on another system (like x86).

While the error was introduced with `zfs` at `0.8.5`, the issue persists with `zfs` at `2.1.6` today.
