From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openresty: default more explicitly to no modules
Date: Sun, 06 Feb 2022 08:27:49 +0000
Message-ID: <158333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158333
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Set modules explicitly for the openresty package. Otherwise, the use of
`callPackage ../nginx/generic.nix` will take 'modules' from the
top-level, which may include a 'modules' variable set in an overlay...
which can lead to some nicely confusing error messages.

Fixes #158324

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - `nix-build -A nixosTests.openresty-lua` succeeds
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158333
base-commit: bb96e481b317c770281c1bfd9e6face9bfe0888f
