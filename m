From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.03] backport yed updates
Date: Wed, 21 Oct 2020 07:54:59 +0000
Message-ID: <101239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101239
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`yed` does not build on 20.03 due to 

```

builder for '/nix/store/ysgcm7y0m861bk6ncpb1rvp7jmvl848j-source.drv' failed with exit code 1; last 10 log lines:
  100 29261  100 29261    0     0   111k      0 --:--:-- --:--:-- --:--:--  111k
  unpacking source archive /build/yEd-3.19.1.1.zip
  [/build/yEd-3.19.1.1.zip]
    End-of-central-directory signature not found.  Either this file is not
    a zipfile, or it constitutes one disk of a multi-part archive.  In the
    latter case the central directory and zipfile comment will be found on
    the last disk(s) of this archive.
  unzip:  cannot find zipfile directory in one of /build/yEd-3.19.1.1.zip or
          /build/yEd-3.19.1.1.zip.zip, and cannot find /build/yEd-3.19.1.1.zip.ZIP, period.
  do not know how to unpack source archive /build/yEd-3.19.1.1.zip
cannot build derivation '/nix/store/g0j9kvrq06jaqy6vbqij7jackvdqij5s-yEd-3.19.1.1.drv': 1 dependencies couldn't be built
```

And I hope this fixes the issue.

###### Things done

`git cherry-pick -x -s ...`

---

@abbradar (pkg maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101239
base-commit: e09c7f0b1f80453d77687ff09fa4c396a25a6def
