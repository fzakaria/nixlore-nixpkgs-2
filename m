From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: buildPythonPackage: perform tests in separate derivation
Date: Wed, 17 Jun 2020 16:29:06 +0000
Message-ID: <90240.c645479926@nixpkgs.nixlore.dev>
In-Reply-To: <90240@nixpkgs.nixlore.dev>
References: <90240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90240#issuecomment-645479926
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the build succeed implying that the tests passed is quite convenient, but perhaps I'm also missing the motivation.

One thing that would be useful is downloading a bunch of packages from Hydra but re-running the tests locally (but without recompiling) for packages that use CUDA or CPU-specific features.

Perhaps only vaguely related, but one thing I've wished for is an `impureCheckPhase` (surely proposed elsewhere) which would allow downloading data.  A separate derivation would be one way (perhaps overkill) to prevent leaking nondeterminism from these impure tests into the package itself.
