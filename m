From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Thu, 18 May 2023 15:03:00 +0000
Message-ID: <229786.c1553198816@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#issuecomment-1553198816
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gentle ping. Did you get further in fixing the recursion problem?

Sorry about the lack of updates here. I’ve been posting daily updates on Matrix.

I resolved the infinite several days ago and have been working on cleaning up the paths in the final output. There was a bug in cctools’s `strip` that was leaving references to the bootstrap tools paths in one of compiler-rt’s archives. The cycle time on fixing that was pretty awful (having to do a full build of the stdenv takes hours), so it took a few days to find and implement a solution.

The current status is x86_64-darwin built a clean stdenv as of this morning. I found a problem with xpc and configd when trying to build something with it, but I think I resolved it. I started another rebuilding of the stdenv, and I’m also building Wine as a test case.

I’m using Wine as a test case because its build process pulls in quite a bit of stuff (including building cross-compilers for the Windows DLLs). I might also try building some Haskell and Qt stuff.

If that all works, I’ll clean up the PR and the  mark it ready. I do want to move the CF hook into CF itself and apply it unconditionally, which I haven’t yet. The stdenv itself doesn’t use CF, so that should be okay to do. CF is only included as an `extraBuildInput`.
