From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.postgresql-wal-receiver needs to be ported to python
Date: Wed, 26 Aug 2020 08:14:12 +0000
Message-ID: <96347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96347
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/tests/postgresql-wal-receiver.nix` still imported `nixos/lib/testing.nix`, which is somewhat private API of `nixos/tests/make-test.nix`, the old perl driver.

Once we remove `nixos/tests/make-test.nix`, we don't want to keep around `nixos/lib/testing.nix`.

 - This test still needs to be ported to `python`
 - It should probably be updated to just use `make-test-python.nix`, as most other simple tests
 - Does it needs to set a custom `postgresqlDataDir`? If not, we can remove the tmpfiles hack in the test code, too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96347
