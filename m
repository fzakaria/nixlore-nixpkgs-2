From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python package name normalization
Date: Mon, 03 Aug 2020 22:48:46 +0000
Message-ID: <94629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94629
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There's still a few python packages which aren't normalized E.g. `Fabric, FormEncode`

It would be nice if we did a normalization pass, and gave a warning to the user if they do use the non-normalized name.

Ideally this could be done before the 20.09 release

cc @FRidh 

when I have time, i could create an example PR, however, my current plan would be:

```
  Fabric = callPackage ../development/python-modules/Fabric { };
```
to
```
    fabric = callPackage ../development/python-modules/fabric { };
    Fabric = lib.warn "Fabric has been deprecated, please use 'fabric' instead" self.fabric;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94629
