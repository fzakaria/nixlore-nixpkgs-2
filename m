From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Sun, 28 Nov 2021 00:49:12 +0000
Message-ID: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## NOTE: This currently is just a failing test in preparation for the fix, do not merge.

This is just in preparation to fixing #147599, because when using confinement with a non-root user and a restrictive UMask, the leading directories for all of the bind mounts we need in order to execute the program in question will get that UMask as well.

In that issue, I also suggested a workaround, which is to set the following option:

```nix
{ TemporaryFileSystem = [ "/" "/nix" "/nix/store" ]; }
```

While this works, @martined has already opened an upstream issue at https://github.com/systemd/systemd/issues/21548 so before we jump to introduce such ugly things as the workaround above, let's first see what upstream has to say.

Nevertheless, this test case is there so that once we have a definitive answer, we already have a regression test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147639
base-commit: ea469c7eb16e93a1abba3312c873048221c863aa
