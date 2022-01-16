From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Sun, 16 Jan 2022 10:21:02 +0000
Message-ID: <152626.c1013848227@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013848227
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to bisect, doing the following:

1. Clone cockroachdb
1. I put a file `default.nix` with the following contents in the repo folder
  ```
  { ... }:

  let pkgs = import ../../../../../nix/nixpkgs {};
  in pkgs.cockroachdb_21_2.overrideAttrs (_old: {
    src = ./.;
  })
  ```
  (Adjust the path to `nixpkgs` as you need it)
3. Ideally I could run `git bisect run nix-build` now.

But I'm getting a different error:

```
error: builder for '/nix/store/r83zddndlidacq4lz3nrjqi7glldalww-cockroach-21.2.4.drv' failed with exit code 2;
       last 10 log lines:
       > ./pkg/ccl/sqlproxyccl/run_tenant.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
       > ./pkg/ccl/sqlproxyccl/run_proxy_indirect_crdb.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
       > ./pkg/ccl/sqlproxyccl/run_proxy_direct_crdb.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
       > ./pkg/compose/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
       > ./pkg/compose/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
       > ./dev: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
       > configuring
       > building
       > sh: line 1: ps: command not found
       > Makefile:248: *** GOPATH is not set and could not be automatically determined.  Stop.
       For full logs, run 'nix log /nix/store/r83zddndlidacq4lz3nrjqi7glldalww-cockroach-21.2.4.drv'.
```
