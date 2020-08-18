From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: py-multihash requires base58 which no longer supports python2
Date: Tue, 18 Aug 2020 05:13:17 +0000
Message-ID: <95731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95731
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Master branch `py-multihash` fails to build.
```
ERROR: Could not find a version that satisfies the requirement base58<2.0,>=1.0.2 (from py-multihash==0.2.3) (from versions: none)
ERROR: No matching distribution found for base58<2.0,>=1.0.2 (from py-multihash==0.2.3)
```
This can be fixed as soon as py-multihash bumps up its version of base58: https://github.com/multiformats/py-multihash/pull/8

In the mean time, the version constraint needs to be removed and loosened with a `postPatch` and `substituteInPlace`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95731
