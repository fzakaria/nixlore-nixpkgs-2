From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Sun, 28 Jun 2020 16:46:45 +0000
Message-ID: <91689.c650792091@nixpkgs.nixlore.dev>
In-Reply-To: <91689@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#issuecomment-650792091
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another solution might be to use `installCheckPhase` instead of the current `checkPhase` for tests in `buildRustPackage`.

This way `cargo test` can be run with any `checkFlags` / `buildType` without interfering with the desired `buildPhase` output.
