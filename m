From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 18:36:38 +0000
Message-ID: <209063.c1374568601@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1374568601
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my 8 core aarch64-linux VM running 2 jobs in parallel, building the entire stdenv from scratch with no substitutions takes about 40% longer wallclock time with the latest edition of this PR (`6e67eab4`) as compared to the staging commit it's based on (`4acd5a97`). This is not lovely, but doesn't sound immediately unreasonable to me. That is ~55 and ~40 minutes respectively. Note that both still use GCC 9.

I don't know how this ratio might change when looking at an arbitrary change which requires a partial stdenv rebuild.

```
# for each commit above, with system running on nixos-22.11 branch
# get rid of stdenv
nix-collect-garbage
# download sources
nix-build -A pkgs.stdenv --dry-run --option substituters '' 2>&1 | grep '\.tar' | xargs nix-build
# build stdenv
time nix-build -A pkgs.stdenv --option substituters '' -j2
```
