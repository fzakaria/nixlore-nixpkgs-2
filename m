From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dangling symlinks are not currently detected
Date: Mon, 28 Dec 2020 08:06:56 +0000
Message-ID: <107782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107782
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently, we do not detect if you create a dangling symlink in a derivation.

An example where this is a problem and a fix is needed: #107781

We should have a sanity check either in our `fixupPhase` or alternatively through the introduction of a new `internalCheckPhase` where we can detect stuff like this and error out.

The easiest is to simply run something like `find $out -xtype l` and error out on output.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p kinfocenter`
2. notice the error when you try to run `kinfocenter`

**Expected behavior**
`nix-build` should have errored out with a `dangling symlink detected. aborting!` error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107782
