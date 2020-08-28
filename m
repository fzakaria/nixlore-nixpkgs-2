From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add update script
Date: Fri, 28 Aug 2020 11:21:43 +0000
Message-ID: <96366.r477645604@nixpkgs.nixlore.dev>
In-Reply-To: <96366@nixpkgs.nixlore.dev>
References: <96366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96366#pullrequestreview-477645604
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I like this for the following reasons:
* The package name is not necessarily equivalent to the crate name (e.g. `wasm-bindgen` vs `wasm-bindgen-cli`)
* I don't see how `cargoSha256` gets updated
* Several packages need a re-created lockfile first.

If we use an update script like this, we'll probably end up with invalid version updates (e.g. due to r-ryantm's logic that can't catch all cases of rust-related packaging hacks IIRC).
