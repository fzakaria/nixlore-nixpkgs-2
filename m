From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytestCheckHook: Switch from `python -m pytest` to simply `pytest`?
Date: Fri, 15 Sep 2023 09:47:41 +0000
Message-ID: <255262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255262
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary of issue

Many packages in Nixpkgs that use cython extension modules, demonstrate some issues with running tests via `pytestCheckHook`, credit to @natsukium for helping figuring that out.

Generally, the problem is that the extension modules are installed at the `installCheckPhase` at `$out`, and are not `$PWD`. This for instance may cause differences between running `pytest` and running `python -m pytest` - hence the issue title. What's rather peculiar, is the fact that all packages that manage to overcome that use different schemes. The most common of them all is:
```nix
preCheck = ''
  cd $out
'';
```
Below is a list of such packages, and PRs that improved the situation a bit:

- [ ] https://github.com/NixOS/nixpkgs/pull/255254
- [ ] https://github.com/NixOS/nixpkgs/pull/255256
- [ ] https://github.com/NixOS/nixpkgs/pull/255260
- [ ] https://github.com/NixOS/nixpkgs/pull/255471
- [ ] https://github.com/NixOS/nixpkgs/pull/255124
- [ ] https://github.com/NixOS/nixpkgs/pull/251923
- [ ] https://github.com/NixOS/nixpkgs/pull/255607
- [ ] https://github.com/NixOS/nixpkgs/pull/263989#discussion_r1375276452
- [ ] `python3.pkgs.orange3` No PR was made yet to workaround the issue.
- [ ] https://github.com/NixOS/nixpkgs/pull/263989#pullrequestreview-1702811959
- [ ] https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413042131
- [ ] `python3.pkgs.matplotlib`, the common workaround doesn't work due to the directory structure of it, and no other workaround has been found yet (running `pytest` instead of `python -m pytest` has also been tried). See also https://github.com/NixOS/nixpkgs/pull/279317 .
- [ ] `python3.pkgs.freud` (added at https://github.com/NixOS/nixpkgs/pull/313079) has tests that don't pass due to a circular `ImportError`, but do pass if you use `pytest` and not `python -m pytest`. `cd $out` didn't help for `pytestCheckHook`.

Below is the original issue description, opened before further details were investigated. Hence the issues there may be a bit outdated.

## Original issue description

### Describe the bug

While trying to enable tests for [pyerfa](https://github.com/liberfa/pyerfa), I noticed that I got circular imports errors as explained upstream [here](https://github.com/liberfa/pyerfa/issues/112#issuecomment-1721212267). I then ran `git grep circular import` and learned that another Python package, [`pyrevolve`](https://github.com/devitocodes/pyrevolve) is experiencing the same issue on NixOS:

https://github.com/NixOS/nixpkgs/blob/46688f8eb5cd6f1298d873d4d2b9cf245e09e88e/pkgs/development/python-modules/pyrevolve/default.nix#L36-L46

### Steps To Reproduce

For each package that comes out in a `git grep circular import` search, I'll list what I learned, from most interesting, to less interesting:

#### `python3.pkgs.pyrevolve`

Try to build it with this patch:
```diff
diff --git i/pkgs/development/python-modules/pyrevolve/default.nix w/pkgs/development/python-modules/pyrevolve/default.nix
index 754baf91ad38..33df5d177f4d 100644
--- i/pkgs/development/python-modules/pyrevolve/default.nix
+++ w/pkgs/development/python-modules/pyrevolve/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   # ImportError: cannot import name 'crevolve' from partially initialized module 'pyrevolve'
   # (most likely due to a circular import)
   checkPhase = ''
-    pytest
+    python -m pytest
   '';
 
   pythonImportsCheck = [
```
Which does the same as replacing `pytest` with `pytestCheckHook`, and removing the overriding `checkPhase`. Note how the tests now fail.

#### `python3.pkgs.orange3`

Seems like a very similar case to what happens in `python3.pkgs.pyrevolve`, but replacing `python -m pytest` with `pytest` doesn't resolve the issue. I also haven't opened an issue upstream because I'm not sure whether this is our fault or theirs.

I tested this issue using this patch
```diff
diff --git i/pkgs/development/python-modules/orange3/default.nix w/pkgs/development/python-modules/orange3/default.nix
index cff4a603c846..4a9051548655 100644
--- i/pkgs/development/python-modules/orange3/default.nix
+++ w/pkgs/development/python-modules/orange3/default.nix
@@ -24,6 +24,7 @@
 , pyqtgraph
 , pyqtwebengine
 , python
+, pytest
 , python-louvain
 , pythonOlder
 , pyyaml
@@ -104,8 +105,13 @@ let
       baycomp
     ];
 
-    # FIXME: ImportError: cannot import name '_variable' from partially initialized module 'Orange.data' (most likely due to a circular import) (/build/source/Orange/data/__init__.py)
-    doCheck = false;
+    doCheck = true;
+    nativeCheckInputs = [
+      pytest
+    ];
+    checkPhase = ''
+      pytest
+    '';
 
     pythonImportsCheck = [ "Orange" "Orange.data._variable" ];
 
```
#### `python3.pkgs.primer3`

The circular import issue is mentioned there in a comment, but that comment seems maybe inaccurate to me, and the same testing failure is observed when adding `pytest` to `nativeCheckInputs`, and when running manually `pytest` in `checkPhase`. Comment improvement is in https://github.com/NixOS/nixpkgs/pull/255260

#### `python3.pkgs.xdot`

Don't know why was the purpose of the `circular import` comment, maybe it was outdated. Now a fix for tests and update is available in https://github.com/NixOS/nixpkgs/pull/255254 .

#### `python3.pkgs.iniconfig`

Not exactly this issue, but rather it is a form of https://github.com/NixOS/nixpkgs/issues/63168 . Improvement for the comment near it's `doCheck = false;` is in https://github.com/NixOS/nixpkgs/pull/255256 .

### Expected behavior

No difference between `pytest` and `python -m pytest`.

### Additional context

Problem was investigated also in https://discourse.nixos.org/t/python-package-testing-circular-import-in-a-version-py/33019/ .

### Notify maintainers

@FRidh . Maybe `python3.pkgs.orange3`, and `python3.pkgs.pyrevolve` maintainers @lucasew and @AtilaSaraiva will be also interested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255262
