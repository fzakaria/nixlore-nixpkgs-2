From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update btcpayserver, nbxplorer
Date: Thu, 19 Nov 2020 21:56:59 +0000
Message-ID: <104313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104313
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `btcpayserver` pkg is now built in the same way as the `nbxplorer` pkg:
Use `dotnet publish` instead of `dotnet build` and wrap the executable.

Both packages pass [nix-bitcoin](https://github.com/fort-nix/nix-bitcoin)'s NixOS VM test suite.

To run the test, use the following script.
It leaves no traces (outside of `/nix/store`) on the host system.
```bash
#!/usr/bin/env bash

mkdir -p /tmp/btcpayserver-test/{nixpkgs,nix-bitcoin}
trap "rm -rf /tmp/btcpayserver-test" EXIT
cd /tmp/btcpayserver-test

fetchRepo() { curl -SL https://github.com/$1.tar.gz | tar xz --strip-components=1 -C $2; }
# this PR
fetchRepo erikarvstedt/nixpkgs/archive/ae1716cb7e731f3bf5fb677d1709b9cdbca1d480 nixpkgs
# master as of 2020-11-19
fetchRepo fort-nix/nix-bitcoin/archive/7e81071d0bb2a4cc814660dd4926359c55bdff1a nix-bitcoin

cat > scenarios.nix <<EOF
{ testEnv, ... }:
let
  pkgs = import $(pwd)/nixpkgs {};
in rec {
  btcpayserverUpdate = {
    services.btcpayserver.enable = true;
    services.nbxplorer.package = pkgs.nbxplorer;
    services.btcpayserver.package = pkgs.btcpayserver;
  };
  btcpayserverUpdateRegtest.imports = [
    btcpayserverUpdate
    testEnv.scenarios.regtestBase
  ];
}
EOF
scenarioOverridesFile=$(realpath scenarios.nix) nix-bitcoin/test/run-tests.sh -s btcpayserverUpdate
scenarioOverridesFile=$(realpath scenarios.nix) nix-bitcoin/test/run-tests.sh -s btcpayserverUpdateRegtest
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104313
base-commit: 48c25e5dc9b00397feae456c607b33d68dbcaa7f
