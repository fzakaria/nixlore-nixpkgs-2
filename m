From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Sun, 07 Aug 2022 20:52:47 +0000
Message-ID: <185183.r1064467374@nixpkgs.nixlore.dev>
In-Reply-To: <185183@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#pullrequestreview-1064467374
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What I'm confused about is that this should have never worked in the first place, for a few reasons:

1. Your hash for the crate source is wrong (off by one character).
2. Your patch for copying the `Cargo.lock` doesn't apply to the dependency tarball generation, which means the build still fails.
2. The tests depend on a nightly compiler, which we don't ship (and `rustPlatform` doesn't use).

Due to these reasons, I propose the following solution, which I have locally and can push if you'd like (or you can make the changes yourself):

1. Only use the crate source, we don't care about the tests fixtures
2. `rm test/tests.rs` in `postPatch`, to stop the tests that require nightly from running

Making these changes locally has this building successfully for me.
