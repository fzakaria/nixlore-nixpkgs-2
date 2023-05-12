From: "arjunkathuria" <arjunkathuria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update configuration-darwin.nix with streamly_0_8_3
Date: Fri, 12 May 2023 07:15:42 +0000
Message-ID: <231425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231425
X-GitHub-Login: arjunkathuria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Extends configuration-darwin.nix to add `streamly_0_8_3` as having a `Cocoa` framework dependency, just like the normal `streamly` package.

`streamly_0_8_3` package fails to build on `aarch64-darwin` at the moment with the truncated error output as follows
```
> error: ld: framework not found Cocoa
> clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

but the normal `streamly` package builds fine. I suspected this was the reason and thus submitting a PR for it.

###### Things done

1. Adds Cocoa as a dependency for `streamly_0_8_3`


cc:- @maralorn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231425
base-commit: 062061744fcf9cedb11a9e2d2198ef0adfbd516f
