From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Fri, 03 Feb 2023 22:25:46 +0000
Message-ID: <207135.c1416482506@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1416482506
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is if we merge the GCC 9->12 for `aarch64-linux` in order to cause a suitable bootstrap tarball to be built, significant amounts of software will break.

All relevant packages being now on gcc11Stdenv (by doing a treewide search on `/201254`), they should be mostly fine if they already work on x86_64-linux. Of course, someone has to check if they still work with gcc12Stdenv.

I'm also rebuilding the bootstrap tools with GCC 12 on https://github.com/NixOS/nixpkgs/commit/dac3b0d87329edf225ea7d2ed68b9ab79ca8c53b. Let me know if anyone prefers a newer commit.
