From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Wed, 23 Aug 2023 02:51:19 +0000
Message-ID: <250885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of Changes

> **Note**
> This was reviewed by and merged on 2023-08-29 with the [Nixpkgs Architecture Team](https://nixos.org/community/teams/nixpkgs-architecture.html) and others that joined the meeting!

This is part of the implementation of accepted [RFC 140](https://github.com/NixOS/rfcs/pull/140). This is split off from https://github.com/NixOS/nixpkgs/pull/237439 in order to make the CI implementation faster and easier.

In particular, this PR does two things:
- Adds a CLI tool that can check the validity of Nixpkgs according to RFC 140:
  ```
  ❯ nix-build -A tests.byName
  /nix/store/l81h9spf2h0b84g4h0n15mv92d4i27m1-nixpkgs-check-by-name
  ❯ result/bin/nixpkgs-check-by-name --help
  Program to check the validity of pkgs/by-name

  Usage: nixpkgs-check-by-name <NIXPKGS>

  Arguments:
    <NIXPKGS>  Path to nixpkgs
  ```
  Notably this is only exposed under `tests`, it's not intended to be stable.
- Ensures that the CLI tool will always be successfully built in the nixpkgs-unstable channel.
  This allows https://github.com/NixOS/nixpkgs/pull/237439 to then just fetch the tool from the nixos-* channels (potentially with some pinning inbetween), without having to do any compilation, allowing it to check all PR's without any build delay, even ones that would cause mass rebuilds.
  Notably this only works because the tool only needs to do a minimal Nix evaluation, which can run in `--readonly-mode` (therefore not even writing anything to the store).

## Things done
- [x] Tests
- [x] Contributor documentation
- [x] Clean code

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250885
base-commit: cbb59a14ddbaa9066820f9b2faca2b677e3103bf
