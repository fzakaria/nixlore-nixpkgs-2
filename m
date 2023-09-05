From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [23.05] Backport simple package paths: part 1b
Date: Tue, 05 Sep 2023 15:03:04 +0000
Message-ID: <253442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253442
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is the backport of #237439, as written [in RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#pr-1-the-directory-structure).

Notably we only need to backport the first commit of that PR, since it introduces the machinery and documentation for the new `pkgs/by-name` directory. The other two commits aren't strictly necessary:
- The updates to the quick-start documentation would have to change the stable NixOS manual, which shouldn't be done, relates to #245243.
- The move of `hello` to `pkgs/by-name` isn't necessary

Let's only merge this in a couple days once we're sure that #237439 works without problems.

## Things done

- [x] Added a package definition to `pkgs/by-name` with some mistakes and verified that the tool detects them
- [x] Running in CI: https://github.com/NixOS/nixpkgs/actions/runs/6086402172/job/16512693623?pr=253442

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253442
base-commit: ecfe1efd5ef4286d77d3dc09c598714708798ac8
