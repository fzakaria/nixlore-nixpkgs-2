From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bintools: Add response file support to `ld-wrapper`
Date: Tue, 31 Jan 2023 19:10:18 +0000
Message-ID: <213831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213831
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation behind this is to alleviate the problem described in https://github.com/NixOS/nixpkgs/issues/41340.  I'm not sure if this completely fixes the problem, but it eliminates one more area where we can exceed command line length limits.

This is essentially the same change as in #112449, except for `ld-wrapper.sh` instead of `cc-wrapper.sh`.

However, that change alone was not enough; on macOS the `ld` provided by `darwin.cctools` fails if you use process substitution to generate the response file, so I put up a PR to fix that:

https://github.com/tpoechtrager/cctools-port/pull/131

… and I included a patch referencing that fix so that the new `ld-wrapper` still works on macOS.

I verified that the `ld` provided by `.#bintools` now correctly handles response files without a segmentation fault

###### Things done

- Built on platform(s)
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213831
base-commit: 90904c440eb6b99cc18d073a490d92788ec96ad0
