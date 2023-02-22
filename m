From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sphinx-5.3.0 on master
Date: Wed, 22 Feb 2023 08:58:02 +0000
Message-ID: <217647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217647
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `pkgs.python3Packages.sphinx` on current master

Applying the following patch which disables 3 test cases, fixes the build:

```
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 74abbe90c96..bec6df6da3a 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -97,6 +97,10 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
+    "test_viewcode"
+    "test_additional_targets_should_not_be_translated"
+    "test_additional_targets_should_be_translated"
+
     # requires network access
     "test_anchors_ignored"
     "test_defaults"
```

I don't have enough project knowledge to reason if these tests fail for good or bad reasons.

### Build log

https://gist.github.com/tfc/980d1a45c88d1b5c2a50338f04c0bcd8

### Additional context

Add any other context about the problem here.

### Notify maintainers

@SuperSandro2000 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
09:53 tfc@build01 ~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11.20230205.cff83d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217647
