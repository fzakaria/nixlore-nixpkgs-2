From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sun, 04 Oct 2020 16:54:17 +0000
Message-ID: <98785.c703283745@nixpkgs.nixlore.dev>
In-Reply-To: <98785@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#issuecomment-703283745
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Substrate has had multiple bumps to master since I have opened this PR. The way cargo works is that you define some source for a dependency in the `Cargo.toml` file and the specific source is fixed in the `Cargo.lock` file. So even though in the `Cargo.toml` we are referencing `master`, the `Cargo.lock` fixes a specific commit so that everyone builds the same thing every time.

You can have a look at how dependencies are defined in polkadot for example (https://github.com/paritytech/polkadot/blob/master/service/Cargo.toml#L21) where substrate master is also referenced, but the specific commit that they point to is defined in the [`Cargo.lock`](https://github.com/paritytech/polkadot/blob/master/Cargo.lock).

As far as this PR goes I had to patch one cargo dependency in order to use a more recent version, I did this by pointing a dependency to the git master branch version https://github.com/NixOS/nixpkgs/blob/5bafcbf7c184e93b6898c5faf5b2f8bde8455027/pkgs/applications/blockchains/polkadot/substrate-wasm-builder-runner.patch#L25 in the `Cargo.toml` file, but the exact commit that will be checked out is defined here https://github.com/NixOS/nixpkgs/blob/5bafcbf7c184e93b6898c5faf5b2f8bde8455027/pkgs/applications/blockchains/polkadot/substrate-wasm-builder-runner.patch#L11 in the `Cargo.lock` file.
