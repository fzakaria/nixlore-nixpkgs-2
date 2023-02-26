From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustPlatform.buildRustPackage` removes hidden directories from submodules during dependency vendoring when `cargoSha256` is used
Date: Sun, 26 Feb 2023 15:05:24 +0000
Message-ID: <218424.c1445384166@nixpkgs.nixlore.dev>
In-Reply-To: <218424@nixpkgs.nixlore.dev>
References: <218424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218424#issuecomment-1445384166
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be an issue with `cargo vendor`, I can reproduce this without nix.

For now you can vendor the Cargo.lock and use `cargoLock`, we are planning to migrate to that for all rust packages: https://github.com/NixOS/nixpkgs/pull/217084
