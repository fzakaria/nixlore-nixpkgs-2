From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 11:52:37 +0000
Message-ID: <221229.r1345752815@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#pullrequestreview-1345752815
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The only impurity of Rust builder is the dependency downloading for the root `Cargo.lock`. If it's the only issue, we can use `rustPlatform.{fetchCargoTarball,cargoSetupHook}` to vendor it in a normal `mkDerivation`. This can hopefully get rid of all sub-derivations of `buildRustPackage` and `fakeCargo`.

There's a package doing this technique for example: https://github.com/NixOS/nixpkgs/blob/0fddb7adbc43e692335cbbd1f736e16b51bb22e2/pkgs/development/tools/ashpd-demo/default.nix#L37
