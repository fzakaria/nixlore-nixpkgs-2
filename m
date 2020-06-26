From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.cassandra-driver broken
Date: Fri, 26 Jun 2020 08:45:42 +0000
Message-ID: <91570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91570
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`pythonPackages.cassandra-driver` fails with a missing dependency `geomet`.

**To Reproduce**
```
nix-repl> :b python37Packages.cassandra-driver
builder for '/nix/store/ylqn1g76azz8g1skmwmnbfwfg482bgkb-python3.7-cassandra-driver-3.23.0.drv' failed with exit code 1; last 10 log lines:
  adding 'cassandra_driver-3.23.0.dist-info/top_level.txt'
  adding 'cassandra_driver-3.23.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/cassandra-driver-3.23.0/dist /build/cassandra-driver-3.23.0
  Processing ./cassandra_driver-3.23.0-cp37-cp37m-linux_x86_64.whl
  ERROR: Could not find a version that satisfies the requirement geomet<0.2,>=0.1 (from cassandra-driver==3.23.0) (from versions: none)
  ERROR: No matching distribution found for geomet<0.2,>=0.1 (from cassandra-driver==3.23.0)
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/ylqn1g76azz8g1skmwmnbfwfg482bgkb-python3.7-cassandra-driver-3.23.0.drv' failed
```
**Additional context**

See failed job: https://hydra.nixos.org/build/123017346

**Notify maintainers**

@jonringer @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91570
