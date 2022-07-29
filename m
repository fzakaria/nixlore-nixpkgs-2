From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Fri, 29 Jul 2022 19:43:35 +0000
Message-ID: <183712.c1199890459@nixpkgs.nixlore.dev>
In-Reply-To: <183712@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#issuecomment-1199890459
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, a few things:
1. `cargo add` is no longer a part of `cargo-edit`, it's now directly integrated in Cargo.
2. `cargo-edit` v0.9.0's (the version that this modification was originally made with) `--offline` doesn't even seem to work. I added a random dependency that wasn't in `Cargo.lock` in `cargoUpdateHook` (with `--offline`) and it worked just fine. This is because [this code path](https://github.com/killercup/cargo-edit/blob/3f5cf4fd7a2ac0e9fdeb1dac25a76b9a8c2c1dd3/src/bin/add/add.rs#L319) doesn't respect the offline flag, which makes it so the offline flag [only controls if the registry is updated or not](https://github.com/killercup/cargo-edit/blob/3f5cf4fd7a2ac0e9fdeb1dac25a76b9a8c2c1dd3/src/bin/add/add.rs#L557).

I think we should just switch back to patching, or write a minimal tool to parse the TOML of `Cargo.lock`, pull the `zstd-sys` version, and then add it to `Cargo.toml`. Ideally the first one.

cc @Artturin, who originally added the `cargo-edit` usage.
