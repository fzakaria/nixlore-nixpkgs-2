From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 11:16:51 +0000
Message-ID: <209063.c1374443813@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1374443813
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like it if theoretically bootstrapTools wouldn't need any further updates except for maybe adding new platforms.

Is it practical though? Even today we are using `gcc-8` (went out of upstream support last year) to build latest and greatest `binutils`, `gcc` and friends. What do we do if `gcc-8` starts generating something strange on fresher `glibc`? Say, for fancy new `__int128` type. backport fixes and features back to `gcc-8` source release? Do you even want to debug years old compiler just to get something fresh and working? I would say having reasonably fresh (1-2 years old) `bootstrapTools` is an inevitable requirement unless we want to build a chain of compilers within a few releases from one another to get to the fresh state auto of the very old `bootstrapTools` (and then manage these compiler chains on a per-architecture basis).
