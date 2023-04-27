From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Thu, 27 Apr 2023 21:53:14 +0000
Message-ID: <225938.c1526562919@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1526562919
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way we could disable `#![deny(warnings)]` without disabling the deny-by-default lints @oxalica mentions?

`--cap-lints=warn` is slightly better than `--cap-lints=allow`, if we do want to ignore them anyway. `--cap-lints=warn` will still print warnings when it needs to, but won't block the complication. 

> Regardless, we definitely shouldn't use RUSTFLAGS to do it, but maybe there's some other way we could do it.

I find this env var: `CARGO_BUILD_RUSTFLAGS='--cap-lints=warn'`
- It behaves like a virtual `.config/config.toml` with `[build] rustflags =`.
- It merges with the real `.config/config.toml` .
- It has lower priority than `RUSTFLAGS` so it can be overridden when necessary.
