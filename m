From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Linux kernel updates 2022-09-29
Date: Fri, 30 Sep 2022 07:30:29 +0000
Message-ID: <193561.c1263211837@nixpkgs.nixlore.dev>
In-Reply-To: <193561@nixpkgs.nixlore.dev>
References: <193561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193561#issuecomment-1263211837
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests do evaluate, but not `kernel-generic.nix` is not a valid entrypoint for evaluation anymore.
For example, `nix-build -A nixosTests.kernel-generic.linux_4_9` and `nix-build nixos/release.nix -A tests.kernel-generic.linux_4_9.x86_64-linux` work fine.
As does `nix-build nixos/tests/kernel-generic.nix -A linux_4_9.test`. Breaking this third way of wiring and invoking the test is not so great. There's probably something hacky we could do with the `//` operator to magically make it work, but that's awful. I'll have another look later.
For the time being at least the code paths used by hydra and ofborg are ok, fwiw.
