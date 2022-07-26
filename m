From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Tue, 26 Jul 2022 14:48:06 +0000
Message-ID: <182980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

context on lock file contents breaks the build when lock files are read
from store paths that depend on other store paths (as can happen in eg
the os-prober tests if the worktree contains a shell script that
references bash by its full store path).

tested by running the `os-prober` test, which fails without this patch and succeeds with it. since any other instances of this problem would have caused a build failure to begin with this is probably low risk.

cc @symphorien

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182980
base-commit: 248f618a57dfcfaf091e555d3f40d17380928f4e
