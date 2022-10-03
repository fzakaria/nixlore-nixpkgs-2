From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init at 3.1.2
Date: Mon, 03 Oct 2022 19:23:48 +0000
Message-ID: <189023.c1265925441@nixpkgs.nixlore.dev>
In-Reply-To: <189023@nixpkgs.nixlore.dev>
References: <189023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189023#issuecomment-1265925441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with:

``` 
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 7 minutes 47 seconds
running tests
Executing cargoCheckHook
++ cargo test -j 64 --release --features=modern,gnosis --target x86_64-unknown-linux-gnu --frozen --workspace --exclude beacon_node --exclude http_api --exclude beacon_chain --exclude lighthouse --exclude lighthouse_network --exclude slashing_protection --exclude web3signer_tests -- --test-threads=64 --skip service::tests::tests::test_dht_persistence --skip time::test::test_reinsertion_updates_timeout
error: none of the selected packages contains these features: gnosis, modern
error: builder for '/nix/store/b423vyc7v39kr92370x1ic338ij8j8fr-lighthouse-3.1.2.drv' failed with exit code 101;
```
