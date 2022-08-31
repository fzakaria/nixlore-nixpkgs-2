From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner: wrong node directory
Date: Wed, 31 Aug 2022 11:50:06 +0000
Message-ID: <189104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189104
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
github-runner looks for `node` in the wrong directory.

This is the log from one of the actions on my CI system:

```
Error: An error occurred trying to start process '/nix/store/5xvlnqw5jbwf2l8s42vwgclgw1p2gfzd-github-runner-2.296.0/externals/node12/bin/node' with working directory '/run/github-runner/....'. No such file or directory
```

I inspected the derivation, and `externals/node12` should be replaced with `externals/node16`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189104
