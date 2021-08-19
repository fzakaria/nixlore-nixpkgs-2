From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callHackageDirect suggests wrong hash in case of multiple revisions
Date: Thu, 19 Aug 2021 01:33:27 +0000
Message-ID: <134747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134747
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I didn't know that Hackage permits multiple versions under same number.
They are called revisions, nix function interface doesn't have any argument for revision.

```
 # callHackageDirect
    #   :: { pkg :: Text, ver :: Text, sha256 :: Text }
    #   -> AttrSet
    #   -> HaskellPackage
    callHackageDirect = {pkg, ver, sha256}:

```

I am updating packages, because of migration to GHC9 and I noticed a trend - several packages
instead of bumping version - reuse old version and revision to disambiguate.

The typical scenario - I set version (e.g. "1.0.0"), I need, and fake SHA to get the correct one on the first run, because it is convenient. nixpkgs gives me some SHA. It turns out that it picks SHA for oldest revision!
I think I am not the one who use the function such a way.

It would nice to check package version for multiple revisions and print hashes and dates for all of them!

Minimum is to extend callHackageDirect comments about Hackage revisions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134747
