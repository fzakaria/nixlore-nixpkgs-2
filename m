From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: fix #243831
Date: Tue, 18 Jul 2023 20:59:24 +0000
Message-ID: <243838.c1640984232@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838#issuecomment-1640984232
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some sections on testing in the nixpkgs documentation. I do not have a lot of experience myself, but I think inspiration can be taken from https://nixos.org/manual/nixpkgs/stable/#tester-testVersion.

That was interesting, but not exactly pertinent.

I’ve added a test via `installCheckPhase`. Interestingly, adding `make test` in `checkPhase` to run Tcl’s own test suite (which includes `clock.test`) does not help, as `make test` sees Tcl’s own tzdata regardless of configure flags. So we need to check the final, installed version.
