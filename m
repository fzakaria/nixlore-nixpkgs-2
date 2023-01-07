From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 11:44:33 +0000
Message-ID: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

**I would like to emphasize that the point of this PR is avoiding technical debt in `stdenv`.  The fact that it [saves rebuilds in some situations](https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374609543) is just an added bonus.**

This PR is [a two-line change](https://github.com/NixOS/nixpkgs/pull/209462/commits/12408bcf9336f7817a10953e9f0b932031f1f297), trivial to revert.  Its parent PR, #209459, is independently useful, and in any event doesn't muck around with the internals of the stdenv stages.

This PR has a child, #209601, which greatly reduces the amount of aarch64 rebuilds, at the expense of complexity.  I'm not sure the complexity is worth it; the point of that PR is to show that there are various complexity/performance tradeoff points available to choose from.

Motivation:

- https://github.com/NixOS/nixpkgs/issues/208412

Incorporates changes from:

- https://github.com/NixOS/nixpkgs/pull/209459

Should fix:

- https://github.com/NixOS/nixpkgs/issues/108111
- https://github.com/NixOS/nixpkgs/issues/108305
- https://github.com/NixOS/nixpkgs/issues/201254

Alternative to:

- https://github.com/NixOS/nixpkgs/pull/209063

###### Things done

- Built on platform(s)
  - [ ] aarch64-linux (in progress)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209462
base-commit: a316325bfa6581c5f4c08b844e4306a116d9f25b
