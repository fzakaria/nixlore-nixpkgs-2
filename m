From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wally-cli:_remove_unnecessary_line_(zsa/wally-c?= =?utf-8?q?li/pulls/1_has_long_been_m=E2=80=A6?=
Date: Tue, 18 May 2021 08:41:13 +0000
Message-ID: <122730.c842977243@nixpkgs.nixlore.dev>
In-Reply-To: <122730@nixpkgs.nixlore.dev>
References: <122730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122730#issuecomment-842977243
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fdidron Sorry I didn't explain clearly. This repository (`nixpkgs`) is pinned to the most recent release of `wally-cli`. The most recent release is [227ce](https://github.com/zsa/wally-cli/commit/227ce6f096efc229187d77c97f97d1a73131e6a2) which [doesn't yet](https://github.com/zsa/wally-cli/blob/227ce6f096efc229187d77c97f97d1a73131e6a2/dfu.go#L180) have the `Sprintf` fix from https://github.com/zsa/wally-cli/commit/0cf3dd904c5d67278d04182debb310c370754da6 (so, l180 in that commit doesn't pass `go vet`). Since this repository requires that `wally-cli` passes `go vet` the build of `wally-cli` fails.

This package is used in the context of the `nix` package manager. So, this would be equivalent in Debian world to `apt install wally-cli` and it fails because of a linting problem. So, we have the choice, here, to pin to a later commit. But, I thought it might be nice to bump `wally-cli` to 2.0.1, or similar, so we can have a stable release to pin to, here.

I hope that clears things up.
