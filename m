From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 10:13:59 +0000
Message-ID: <243619.c2027022996@nixpkgs.nixlore.dev>
In-Reply-To: <243619@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#issuecomment-2027022996
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The first commit, which runs autoreconfHook for some versions and patches ./configure for others. This creates a real footgun. Let's run autoreconfHook everywhere and not patch ./configure.

This is no longer necessary due to the removal of 8.8.4.

> Details? Bug report? A long-form explanation of what has been accomplished and what does/doesn't work should go in the commit message for the last commit.

See #173952, which is a fix for binutils-wrapper. cc-wrapper has the same problem: they reference the build platform's shell in the wrapper script when they should be referencing the host platform's shell.

This results in GHC not being runnable on the host platform without emulating the build platform.

> I'm having trouble understanding this. If the cross-built GHC doesn't work, how does it "allow users to port GHC to platforms that Nixpkgs doesn't support natively"?

Emulation can be used as a workaround.

> Please add an entry to tests.cross.sanity for a good build=x86_64 example of a build that should succeed with this PR? That will guard against anybody undoing all your hard work later on!

Done. I haven't limited it to x86_64, as I assume that cross-compiling should work on any build platform.
