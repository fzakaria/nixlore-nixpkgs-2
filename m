From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sat, 07 Jan 2023 23:43:54 +0000
Message-ID: <209462.c1374655997@nixpkgs.nixlore.dev>
In-Reply-To: <209462@nixpkgs.nixlore.dev>
References: <209462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374655997
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my 8 core aarch64-linux VM running 2 jobs in parallel, building the entire stdenv from scratch with no substitutions takes over 150% longer wallclock time with the latest edition of this PR (`3c29ce0`) as compared to the staging commit used before (`4acd5a97`), which is a substantial and probably unreasonable amount of additional time. That is ~103 and ~40 minutes respectively. Note that I was unable to pre-download the source and the GCC versions are different so this is pessimistic by at least a few minutes.

If I understand correctly as well, any change whatsoever to the stdenv will require the full time to build a stdenv (40 minutes above) plus whatever partial bootstrap rebuild is possible. The bootstrap tools have more programs than the stdenv AFAIK, so there are also more changes which will result in stdenv rebuilds. I would much rather upgrade the bootstrap tools than use this (except possibly in the upgrading of the bootstrap tools).

I did verify though this successfully builds the two test packages (`icu` and `dejagnu`) using GCC 11 without linker errors or runtime aborts.

```
# for each commit above, with system running on nixos-22.11 branch
# get rid of stdenv
nix-collect-garbage
# build stdenv
time nix-build -A pkgs.stdenv --option substituters '' -j2
```
