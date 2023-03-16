From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 22:37:34 +0000
Message-ID: <209870.c1472854565@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472854565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am unable to reproduce this failure locally:

As I wrote, the `tested` job is handled specially by hydra.  You reproduce this by
```
$ nix build -f nixos/release-small.nix nixpkgs.tests.stdenv-gcc-stageCompare.aarch64-linux --dry-run
error: attribute 'tests' in selection path 'nixpkgs.tests.stdenv-gcc-stageCompare.aarch64-linux' not found
```
