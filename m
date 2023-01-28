From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cassandra: fix python reference
Date: Sat, 28 Jan 2023 11:24:22 +0000
Message-ID: <213140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213140
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cassandra: fix python reference

* `cassandra` package builds fine with Python 3. BUT:
  - `cassandra.passthru.tests.nixos` fails as:
    - `Unable to lock JVM memory (ENOMEM). This can result in part of the JVM being swapped out, especially with mmapped I/O enabled. Increase RLIMIT_MEMLOCK or run Cassandra as root.`
    - Also fails with Python2. This PR is not causing it!
      - Python 2 logs: https://termbin.com/aztg
      - Python 3 logs: https://termbin.com/frmnj

* The reason I went for this PR is `nixpkgs-review` gifted me this error:
   - `error: Function called without required argument "python" at /nixpkgs/pkgs/servers/nosql/cassandra/generic.nix:4, did you mean "jython", "python2" or "python3"?`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213140
base-commit: 8142fb901dfc9cd97936eba52515e8d4ce74c852
