From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: Create a generic property testing framework
Date: Thu, 26 Jan 2023 23:10:47 +0000
Message-ID: <212858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212858
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
In https://github.com/NixOS/nixpkgs/pull/205190 some property tests were added, but extending those turns out to be pretty hard, which [was noticed](https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1069177623) in https://github.com/NixOS/nixpkgs/pull/209099 when trying to add more.

This is a draft for a new generic property-testing framework that's pretty simple to use. It should eventually be usable for all the path library functions from https://github.com/NixOS/nixpkgs/issues/210426

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles: 

#### Example 

Here's a messed up regex for the `lib.path.subpath.isValid` check:

```diff
diff --git a/lib/path/default.nix b/lib/path/default.nix
index 96a9244407b..8c6fa15af44 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -34,7 +34,7 @@ let
     else if substring 0 1 value == "/" then
       "The given string \"${value}\" starts with a `/`, representing an absolute path"
     # We don't support ".." components, see ./path.md#parent-directory
-    else if match "(.*/)?\\.\\.(/.*)?" value != null then
+    else if match "(.*/)?\\.\\.(/.+)?" value != null then
       "The given string \"${value}\" contains a `..` component, which is not allowed in subpaths"
     else null;
```

And this is what you get when you try to run the property tests:

```
$ lib/path/tests/run.sh
Running property test normalise-append
Running property test normalise-error
Property test normalise-error failed: Expected variables valid and normalise_success to be the same, but they're not
[awk] subpath = gen_subpath() =
  ../
[awk] valid = subpath_is_valid(subpath) ? "true" : "false" =
  false
[nix] normalise_success = lib.boolToString (builtins.tryEval (lib.path.subpath.normalise subpath)).success =
  true
To reproduce run: lib/path/tests/run.sh normalise-error 15645
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212858
base-commit: e0d9cff0581e25d3824f91ff877dfc15e22148a3
