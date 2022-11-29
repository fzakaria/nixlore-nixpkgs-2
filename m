From: "thomas-huegel" <thomas-huegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reproducibility of Haskell Stack development is broken on NixOS
Date: Tue, 29 Nov 2022 13:58:54 +0000
Message-ID: <203602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203602
X-GitHub-Login: thomas-huegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The command `stack new` suddenly breaks without any configuration change. This may be because the new version expects a new GHC version which is absent from the current distribution.

### Steps To Reproduce
It happens because the Stack resolver seems to be downloaded from the Web. So it gets updated independently from the NixOS packages.

### Expected behavior
Nothing should be updated automatically by default.
Stack should be pinned to a version compatible with the current NixOS release.
If `stack new` works on Monday on some machine, it should work on Tuesday on the same (not updated) machine.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203602
