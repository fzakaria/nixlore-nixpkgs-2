From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] nixosTest: make modular
Date: Tue, 16 May 2023 14:31:37 +0000
Message-ID: <191540.c1549795682@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540#issuecomment-1549795682
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way both `nixosTests` and `nixos/release.nix` load and transform the tests is incredibly ad hoc and fragile.
It appears that `nixosTests` now tries to invoke the test according what we might call the standalone `import ./make-test-python.nix` pattern, considering that `testsForLinuxPackages` appears to receive `{ pkgs = ...; system = ...; }` as its argument. Both `discoverTests` and `handleTest` pass these arguments, but perhaps `discoverTests` is at fault. I really can't tell though, because of all the "legacy" that this code needs to support.

Ideally we'd standardize the solution for both the test matrix "problem" and the package testing problem in one go. That could be https://github.com/NixOS/nixpkgs/pull/176557 or something similar.
