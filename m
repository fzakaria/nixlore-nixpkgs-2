From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Rust (rust-for-linux) in kernel builds (pkgs.linuxKernel.manualConfig)
Date: Wed, 24 May 2023 09:16:11 +0000
Message-ID: <232861.c1560747700@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861#issuecomment-1560747700
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One issue that this PR still has is that bindgen builds against the wrong clang version.

To be precisely: Also passing in a valid `rust-bindgen` from the outside doesn't work.

In `configurePhase`, the line 

`make $makeFlags "''${makeFlagsArray[@]}" oldconfig` 

causes that `RUST_IS_AVAILABLE` is dropped. 

`make $makeFlags "''${makeFlagsArray[@]}" rustavailable` 

fails here as well. `make rustavailable` works if a matching rust-bindgen is passed in from the outside, however..

I don't understand the exact details but providing a specific `kernel-rust-bindgen` within nixpkgs will be the right thing to do.
