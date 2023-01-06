From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib/licenses: default is too permissive
Date: Fri, 06 Jan 2023 19:51:01 +0000
Message-ID: <209364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209364
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the default used for a missing `meta.license` attr is currently quite a bit more permissive than the legal "default license", iiuc "all rights reserved". this appears to be caused by, the `meta.license.{free,redistributable}` attrs defaulting open, when the law defaults closed. would it be possible to make these two align?

one option would be to introduce the `license2` (or `licenses`) attr, and slowly have people migrate, though the pain of such a migration is non trivial.

another option is to fixup [roughly 30 derivations](https://github.com/NixOS/nixpkgs/files/10362734/customlicense.txt) with custom licenses not from `lib/licenses.nix`, and just make a breaking change:
```diff
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -3,7 +3,8 @@
 lib.mapAttrs (lname: lset: let
   defaultLicense = rec {
     shortName = lname;
-    free = true; # Most of our licenses are Free, explicitly declare unfree additions as such!
+    unfree = false; # Software without a license reserves all rights!
     deprecated = false;
   };
```

there are currently [about 300 unlicensed derivation](https://github.com/NixOS/nixpkgs/files/10362552/unlicensed.txt), and we may be putting ourselves in legal jeopardy over this one.

---
[unlicensed list](https://github.com/NixOS/nixpkgs/files/10362552/unlicensed.txt) generated via:
```nix
builtins.attrNames(lib.filterAttrs (k: v: let
  result = builtins.tryEval ((lib.isDerivation v) && ((( v.meta or {} ).license or null) == null));
in result.success && result.value) legacyPackages.x86_64-linux)
```
[custom license list](https://github.com/NixOS/nixpkgs/files/10362734/customlicense.txt) generated via:
```sh
grep -r 'license = {' # plus some manual processing
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209364
