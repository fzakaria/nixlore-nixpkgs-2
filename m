From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 29 Jan 2023 20:18:21 +0000
Message-ID: <209870.c1407760267@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1407760267
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--sysroot` was reverted in https://github.com/NixOS/nixpkgs/pull/213185 as it broke `RUNPATH` lookup for libraries at least for `dmd`. `d-seams` and `llvmPackages_rocm.compiler-rt` (and also break `-idirafter` sequencing, but that could be repaired with careful placement of `-idirafter`). The revert will probably broke your PR as well.
