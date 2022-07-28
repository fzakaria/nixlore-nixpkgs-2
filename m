From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix sparse checkout
Date: Thu, 28 Jul 2022 04:14:19 +0000
Message-ID: <183189.c1197636900@nixpkgs.nixlore.dev>
In-Reply-To: <183189@nixpkgs.nixlore.dev>
References: <183189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183189#issuecomment-1197636900
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally `tests.fetchgit` would be added to `git.passthru.tests` ~~but because of how Nix interacts with FOD hashes, a change in the input (Git, `nix-prefetch-git`) wouldn't result in a rebuild if the FOD output with the specified hash is in the store already. We could do something like add the Git version to the test derivation name, so at least Git version changes can be tested, but then that still leaves the issue of `nix-prefetch-git` changes.~~ ([Never mind](https://nixos.org/manual/nixpkgs/stable/#tester-invalidateFetcherByDrvHash)).
