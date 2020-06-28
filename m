From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Sun, 28 Jun 2020 19:26:06 +0000
Message-ID: <91689.c650810522@nixpkgs.nixlore.dev>
In-Reply-To: <91689@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#issuecomment-650810522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another solution might be to use `installCheckPhase` instead of the current `checkPhase` for tests in `buildRustPackage`.
> 
> This way `cargo test` can be run with any `checkFlags` / `buildType` without interfering with the desired `buildPhase` output.

That sounds like a better solution to me actually. There might be many tests suite that could start to break once we start adding custom build flags.
