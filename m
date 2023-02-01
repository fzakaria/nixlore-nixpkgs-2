From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 23:19:56 +0000
Message-ID: <209870.r1279925010@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#pullrequestreview-1279925010
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I got only through half of the PR. It's just too big. Things that could help me get through it:

- It would help to have a one-pager description of "before" and "after": what we expect to build in which order (at least for `gcc`, `glibc` and `binutils`) and what problems to intermediate stages have: wrong include paths, wrong library paths, binaries built my bootstrapTools toolchain. I could not get the full picture off the new asserts added to the bootstrap and comments that describe it.

- It would help reducing amount of introduced conditionals. I could not follow which ones are for user to define and which ones flip on and off across stages. Making at least some of them local to `stdenv/linux/default.nix` might help a bit. I don't know.
