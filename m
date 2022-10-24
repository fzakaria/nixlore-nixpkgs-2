From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Mon, 24 Oct 2022 13:12:05 +0000
Message-ID: <197478.c1289013314@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1289013314
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 @zowoq Thoughts on 09b7abe1a29c4c47982984d8ea092b9c50031048, just to use `cargoUpdateHook` to copy a `Cargo.lock` into the derivation?

There's another option we can take here, and that's adding a way to specify a `postPatch` that gets passed to `fetchCargoTarball` when using `buildRustPackage`, but I think this is probably the least impactful (since only one other package even uses `cargoUpdateHook`) since we already have it (`cargoUpdateHook`).
