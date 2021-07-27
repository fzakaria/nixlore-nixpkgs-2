From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use command that doesn't exit non-zero
Date: Tue, 27 Jul 2021 15:03:25 +0000
Message-ID: <130592.c887589220@nixpkgs.nixlore.dev>
In-Reply-To: <130592@nixpkgs.nixlore.dev>
References: <130592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130592#issuecomment-887589220
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures appears to be 
```
2021-07-23T12:31:38.5744656Z Errors while running CTest
2021-07-23T12:31:38.5770383Z make: *** [Makefile:126: test] Error 8
2021-07-23T12:31:38.6593610Z builder for '/nix/store/s5dm9vhx44sz965ccwb4q8xan8s5mzn2-aws-c-common-0.6.8.drv' failed with exit code 2
2021-07-23T12:31:38.6630851Z cannot build derivation '/nix/store/59b8wi04ai4apbk638qblxhm9b9xyl6p-aws-sdk-cpp-1.8.121.drv': 1 dependencies couldn't be built
2021-07-23T12:31:41.2115195Z building '/nix/store/w064yafzhw0apwpflf1lwwbr9al0nad3-brotli-1.0.9.drv'...
2021-07-23T12:31:41.2213371Z building '/nix/store/0qj5iqdxyi64xwgiwgf3ypz4r0z3yz29-nlohmann_json-3.9.1.drv'...
2021-07-23T12:31:41.2305852Z cannot build derivation '/nix/store/9xiy2hdxhqiiibb0y21wxb6qg1p6acrs-nix-2.3.14.drv': 1 dependencies couldn't be built
2021-07-23T12:31:41.2312217Z cannot build derivation '/nix/store/n5z2lgm8zv0q97vz7b1z6gmhrvnp2583-nixpkgs-release-checks.drv': 1 dependencies couldn't be built
2021-07-23T12:31:41.2413350Z error: build of '/nix/store/n5z2lgm8zv0q97vz7b1z6gmhrvnp2583-nixpkgs-release-checks.drv' failed
2021-07-23T12:31:41.2455710Z ##[error]Process completed with exit code 100.
2021-07-23T12:31:41.2572093Z Post job cleanup.
2021-07-23T12:31:41.5772807Z [command]/usr/bin/git version
2021-07-23T12:31:41.5865508Z git version 2.32.0
2021-07-23T12:31:41.5919795Z [command]/usr/bin/git config --local --name-only --get-regexp core\.sshCommand
2021-07-23T12:31:41.5968411Z [command]/usr/bin/git submodule foreach --recursive git config --local --name-only --get-regexp 'core\.sshCommand' && git config --local --unset-all 'core.sshCommand' || :
2021-07-23T12:31:41.6467729Z [command]/usr/bin/git config --local --name-only --get-regexp http\.https\:\/\/github\.com\/\.extraheader
2021-07-23T12:31:41.6498723Z http.https://github.com/.extraheader
2021-07-23T12:31:41.6515394Z [command]/usr/bin/git config --local --unset-all http.https://github.com/.extraheader
2021-07-23T12:31:41.6556814Z [command]/usr/bin/git submodule foreach --recursive git config --local --name-only --get-regexp 'http\.https\:\/\/github\.com\/\.extraheader' && git config --local --unset-all 'http.https://github.com/.extraheader' || :
2021-07-23T12:31:41.7077396Z Cleaning up orphan processes
```
