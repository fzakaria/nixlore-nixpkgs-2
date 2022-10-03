From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Mon, 03 Oct 2022 15:50:25 +0000
Message-ID: <143820.c1265670675@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-1265670675
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, I suspect that the named pipes in `make` ([very new](https://git.savannah.gnu.org/cgit/make.git/commit/?id=7ad2593b2d2bb5b9332f4444d8bf93ac6f958bc6)) would simplify this a bit, but I believe the main obstructions are elsewhere.

indeed they are: pipes require all jobserver clients to be honest. very importantly dying jobserver clients (such as happen when nix kills a failing build) are not honest and don't put their tokens back, starving the entire system. some kind of accounting and recovery is needed, and the only way to do that with pipe-like semantics seems to be with [cf]use. (maybe in the future io_uring could do that too, but fuse is more portable)
