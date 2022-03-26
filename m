From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Sat, 26 Mar 2022 19:52:11 +0000
Message-ID: <165871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds the Python package pyqldb with it's dependencies.

This package is the official Amazon QLDB Python Driver and more information can be found in the repository hosting the code:
https://github.com/awslabs/amazon-qldb-driver-python

This is especially useful as there is not other way that I know of to automate setting up QLDB tables etc.

This might be hard to test without actually having a QLDB database, but if you are able to set one up, you could run something like this:
```python
#! /usr/bin/env nix-shell
#! nix-shell -I nixpkgs=./. -i python -p python3 python3Packages.pyqldb

import botocore
import sys
import time
from pyqldb.driver.qldb_driver import QldbDriver


def main(ledger, region, table):
    qldb_driver = QldbDriver(ledger_name=ledger, region_name=region)
    timeout_sec = 5
    sleep_sec = 1

    try:
        print(f"Creating table {table}...", file=sys.stderr, end="", flush=True)
        qldb_driver.execute_lambda(
            lambda executor: executor.execute_statement(f"CREATE TABLE {table}")
        )

        waited_sec = 0
        success = False
        while not success and waited_sec < timeout_sec:
            waited_sec += sleep_sec
            try:
                qldb_driver.execute_lambda(
                    lambda executor: executor.execute_statement(
                        f"SELECT * FROM {table}"
                    )
                )
                success = True
            except (botocore.exceptions.ClientError) as e:
                print(".", file=sys.stderr, end="")
                time.sleep(sleep_sec)

                if success:
                    print("OK", file=sys.stderr)
                else:
                    print("ERROR", file=sys.stderr)
                    sys.exit(
                        f"Failed to select from database after creation within {timeout_sec}s"
                    )
    except (botocore.exceptions.ClientError, botocore.exceptions.NoCredentialsError) as e:
        print("ERROR", file=sys.stderr)
        sys.exit(e)


if __name__ == "__main__":
    main("my-ledger", "us-east-1", "my_table")
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165871
base-commit: fac028f92d64dfb93c0de0ee8a21a940befeedac
