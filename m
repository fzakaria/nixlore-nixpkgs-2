From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module system: `types.attrsWith { nameType, valueType, ... }`?
Date: Wed, 28 Sep 2022 10:30:32 +0000
Message-ID: <193311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193311
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Some attribute sets are not allowed to contain any string as attribute name.
This type will add `nameType` to allow restriction of the names.
It may also add `nameConfigPath` (represented by the figurative `...` in the title) to allow an alternative name for what's currently the `_module.args.name` config value path. (When reconsidering https://github.com/NixOS/nixpkgs/pull/177576)

I'd suggest this type to be lazy like `lazyAttrsOf`, or at least make that the default behavior (`lazy ? true`).

Example:
 - nixosTest node names must be valid python identifiers
   https://github.com/NixOS/nixpkgs/pull/181482
 - some key-value formats may reject empty names or names with weird characters such as newlines

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193311
