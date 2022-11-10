From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.64.0 -> 1.65.0
Date: Thu, 10 Nov 2022 13:30:57 +0000
Message-ID: <199664.c1310285765@nixpkgs.nixlore.dev>
In-Reply-To: <199664@nixpkgs.nixlore.dev>
References: <199664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199664#issuecomment-1310285765
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to build https://github.com/NixOS/nixpkgs/commit/763c18eb1e6d4160c47d8cf3c6d09ab02156f64d and it seemed mostly successful. Unfortunately it didn't finish as a few packages appear to be hung:

> 4/11111/11124 built (179 failed)

However trying to build 137017341b809b8a0f01576849331cbafe756283 I am getting an eval error.

```
% nixpkgs-review pr --no-shell --post-result -c commit $(c) --build-args '-j4 --cores 32 --max-silent-time 3600'
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/199664/head:refs/nixpkgs-review/1
$ git worktree add /home/kevincox/.cache/nixpkgs-review/pr-199664-11/nixpkgs 137017341b809b8a0f01576849331cbafe756283
Preparing worktree (detached HEAD 137017341b8)
Updating files: 100% (32616/32616), done.
HEAD is now at 137017341b8 rustc: 1.64.0 -> 1.65.0
error: Function called without required argument "libusb" at /home/kevincox/.cache/nixpkgs-review/pr-199664-11/nixpkgs/pkgs/development/tools/rust/humility/default.nix:4, did you mean "librsb", "libusb1" or "ibus"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/nci1s3y693yifx3kqg0cd81p8alybnqk-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /run/user/1000/tmpht_x_zp3; }) failed to run, /run/user/1000/tmpht_x_zp3 was stored inspection
https://github.com/NixOS/nixpkgs/pull/199664 failed to build
```
