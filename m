From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hybrid-bar: init at 0.4.9
Date: Mon, 04 Sep 2023 09:30:17 +0000
Message-ID: <200208.c1704930935@nixpkgs.nixlore.dev>
In-Reply-To: <200208@nixpkgs.nixlore.dev>
References: <200208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200208#issuecomment-1704930935
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200208` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hybrid-bar

Error Log
```
error: builder for '/nix/store/p5v6yj9krsy106b7v0xb1yivv3n9ds5m-hybrid-bar-0.4.9.drv' failed with exit code 224;
       last 10 log lines:
       >    Compiling lxinfo v0.1.2
       >    Compiling json v0.12.4
       >    Compiling hybrid-bar v0.4.9 (/build/source)
       >     Finished release [optimized] target(s) in 2m 55s
       >      Running unittests src/main.rs (target/aarch64-unknown-linux-gnu/release/deps/hybrid_bar-ba734b45199923df)
       > Unknown option --test-threads=2
       > error: test failed, to rerun pass `--bin hybrid-bar`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/aarch64-unknown-linux-gnu/release/deps/hybrid_bar-ba734b45199923df --test-threads=2` (exit status: 224)
       For full logs, run 'nix-store -l /nix/store/p5v6yj9krsy106b7v0xb1yivv3n9ds5m-hybrid-bar-0.4.9.drv'.
error: 1 dependencies of derivation '/nix/store/l1ndygmcpc2by330cyr45s9wkjwjqmh5-review-shell.drv' failed to build
```
Should we disable the tests on aarch64-linux?
