From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: prevent SSE2 instructions in i686 output
Date: Mon, 12 Apr 2021 08:28:49 +0000
Message-ID: <118917.c817603982@nixpkgs.nixlore.dev>
In-Reply-To: <118917@nixpkgs.nixlore.dev>
References: <118917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118917#issuecomment-817603982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the only thing that worked for this device was cross-compiling with `rustc.config = "i586-unknown-linux-gnu";`.  But Nix crashes when copying file because of SSE2 instructions in libboost_context, regardless of the target (i586/i686) it's compiled for.

So:

a) I wonder if we should switch to the i586 rustc target by default for our i686 target. This is what some Rust developers apparently recommend for getting rid of any SSE2 instructions [[Source](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=973414#97)]. It might be challenging though, because there is no rustc bootstrap tarball for i586. We would have to trick it into using an i686 bootstrap tarball as base, or provide our own.
b) I wonder if it's worth it, since more things would need fixing to run on non-SSE2 i686 processors. Maybe we should increase the baseline for i686 instead, like Rust, Fedora and Debian have now done.
