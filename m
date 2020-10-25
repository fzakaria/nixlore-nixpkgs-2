From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecl: fails to build on MacOS
Date: Sun, 25 Oct 2020 21:52:40 +0000
Message-ID: <101615.c716218131@nixpkgs.nixlore.dev>
In-Reply-To: <101615@nixpkgs.nixlore.dev>
References: <101615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101615#issuecomment-716218131
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check if there is any difference in build instructions between macOS and Linux upstream?

There are no differences in instructions, but I think some assumptions are made based on the host system. For example, the Nix `stdenv` on Darwin uses `clang` instead of `gcc`, so one thing I tried was switching to `gccStdenv` explicitly, just in case `gcc` was assumed: this then fails because some of the Apple core header files are needed, and only clang on Mac has them. So apparently `clang` is assumed on MacOS.

But, an idea: hey @dkochmanski, do you have a guess at what might be happening here, based on the info in the issue above?
