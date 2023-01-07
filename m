From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] stdenv: add rebootstrap parameter
Date: Sat, 07 Jan 2023 11:27:02 +0000
Message-ID: <209459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209459
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is just for testing/development purposes.  It should never be enabled for production builds.

This makes it very easy to find out if stale bootstrapFiles are the cause of some problem.

Building with `rebootstrap=stdenv.hostPlatform.isFoo` would be a useful thing to have in the "large" Hydra jobset.  It's basically like `nix build -f pkgs/top-level/release.nix stdenvBootstrapTools.x86_64-linux.test` but it builds all of stdenv using the normal nixpkgs expressions instead of just building `hello` with a custom expression.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] powerpc64le-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209459
base-commit: 41454e267b48689f14915184f341dda5b594e678
