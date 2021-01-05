From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympy: 1.6.2 -> 1.7.1
Date: Tue, 05 Jan 2021 16:37:59 +0000
Message-ID: <107663.c754750771@nixpkgs.nixlore.dev>
In-Reply-To: <107663@nixpkgs.nixlore.dev>
References: <107663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107663#issuecomment-754750771
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `singular.pyx` Sage segfault is intermittent, doesn't happen too often, happens upstream too and is unfixed there (https://trac.sagemath.org/ticket/30945). If that's the only failure (which was the case on the x86_64 builder), I think we can consider the test run a success.

Edit: Looks like the aarch64 build was killed. It had to build a jdk and R for some reason, so it probably timed out before it could run the tests. If those outputs are cached it should run fine next time, let's see.

@ofborg build sage
