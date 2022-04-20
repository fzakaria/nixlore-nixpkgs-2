From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Wed, 20 Apr 2022 00:41:07 +0000
Message-ID: <168213.c1103305041@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1103305041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: the "correct" fix for the stack-protector issue on powerpc64le is #169378.

However that PR involves a significant change to the stdenv bootstrapping process in order to make the code do what the comments in stdenv/linux/default.nix say it does (which isn't the same thing!).  Merging something like that right now is not appropriate, so it needs to wait until staging reopens for major changes on 2022-May-15.  I've marked #169378 as a draft because I don't want to hassle reviewers during this stressful pre-release period -- especially because the number of people qualified to review that PR is very small.  However the code is ready for review, has gone through a rebuild-the-world on powerpc64le, and should finish a rebuild-the-world on x86_64 tomorrow and aarch64 by the end of this week.

As soon as staging reopens, and people have had time to decompress and rest, I would appreciate your assistance in recruiting reviewers for #169378.  Once that merges, this PR becomes 100% usable.
