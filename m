From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: servant: override use fixed (stale) hash for servant-sphinx-documentation
Date: Wed, 23 Dec 2020 10:22:59 +0000
Message-ID: <107455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107455
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently building `haskellPackages.servant` without using binary substitutes results in error:
```
hash mismatch in fixed-output derivation '/nix/store/p7ydj1qvdwjy4mlzhfxj00rjyvr6q00i-source':
  wanted: sha256:0xk3czk3jhqjxhy0g8r2248m8yxgvmqhgn955k92z0h7p02lfs89
  got:    sha256:0gkgaajky4mqhywchgxcl2hlx0x5m07g5b06i3i56dn4ig4c69f7
cannot build derivation '/nix/store/bi55bjz7n9k2xwqklyb4zmwpq47lzksh-servant-sphinx-documentation-0.18.2.drv': 1 dependencies couldn't be built
```

**To Reproduce**
Build `haskellPackages.servant` while *not* using substitutes and *not* having cached the mentioned fixed-hash derivation already.

**Expected behavior**
Build should succeed, sources should be able to fetch.

**Additional context**

`pkgs/development/haskell-modules/configuration-common.nix` has an override for `servant` docs:
```
  servant =
    let
      ver = super.servant.version;
      docs = pkgs.stdenv.mkDerivation {
        name = "servant-sphinx-documentation-${ver}";
        src = "${pkgs.fetchFromGitHub {
          owner = "haskell-servant";
          repo = "servant";
          rev = "v${ver}";
          sha256 = "0xk3czk3jhqjxhy0g8r2248m8yxgvmqhgn955k92z0h7p02lfs89";
        }}/doc";
...
```

It uses fixed `sha256` but non-fixed `ver = super.servant.version`. It seems the hash has not been updated in a while, in current master `ver = "0.18.2"`, but the hash in fact corresponds to `ver = "0.16.2"`.

I could just post a PR to update the hash, and I can see it was fixed before, for example https://github.com/NixOS/nixpkgs/pull/44948, but it looks like as it is, the override will break every time servant version is bumped, and in a mostly invisible manner to everyone (once it's cached using hash, it stays even if it cannot be fetched anymore by `rev`). Perhaps there is a better way to write it? (I did not really dig into why this override is needed at all.)

**Notify maintainers**
@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107455
