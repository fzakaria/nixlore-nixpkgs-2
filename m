From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.setuptools-rust: 0.11.6 -> 0.12.1
Date: Sat, 20 Mar 2021 06:44:33 +0000
Message-ID: <116954.c803261374@nixpkgs.nixlore.dev>
In-Reply-To: <116954@nixpkgs.nixlore.dev>
References: <116954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116954#issuecomment-803261374
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be using this `https://github.com/PyO3/setuptools-rust/issues/112` feature make the hook easier?

Doesn't really affect `setuptools-rust` itself, which doesn't use any hook (outside the normal Python hooks). If projects upload sources to PyPI with vendored crates, then the corresponding derivations should not need `cargoSetupHook`. But that was already true if a project vendored their crates.

> Maybe cross compilation could benefit from `https://github.com/PyO3/setuptools-rust/pull/96`?

Could be. Unfortunately, the last time I tested, cross-compilation failed far before the build would actually a get to a `setuptools-rust` or `maturin` based package. But maybe `master` was just in a bad state at that point.
