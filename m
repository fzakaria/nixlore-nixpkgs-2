From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sun, 27 Sep 2020 18:54:37 +0000
Message-ID: <98785.rc495603310@nixpkgs.nixlore.dev>
In-Reply-To: <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495603310
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/substrate-wasm-builder-runner.patch b/pkgs/applications/blockchains/polkadot/substrate-wasm-builder-runner.patch
> @@ -0,0 +1,25 @@
> [...]
> ++++ b/Cargo.toml
> +@@ -112,3 +112,6 @@ polkadot = { path = "/usr/bin/polkadot" }
> + 
> + [package.metadata.rpm.files]
> + "../scripts/packaging/polkadot.service" = { path = "/usr/lib/systemd/system/polkadot.service", mode = "644" }
> ++
> ++[patch.crates-io]
> ++substrate-wasm-builder-runner = { git = "https://github.com/paritytech/substrate", branch = "master" }

just noticed that this follows master, but that's not a stable endpoint... an update to their master will break the build. Please use a commit instead
