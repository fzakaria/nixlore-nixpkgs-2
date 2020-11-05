From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 18:39:16 +0000
Message-ID: <102613.c722564528@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722564528
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I came up with something useful:
```
[10:35:00] jon@jon-desktop /home/jon/projects/nixpkgs (requiredPythonModules)
$ nix-build -A python3Packages.hypothesis
trace: warning: Using propagatedBuildInputs for python modules has been deprecated
trace: warning: Using propagatedBuildInputs for python modules has been deprecated
these derivations will be built:
  /nix/store/zi6xgblclc0z4cb7211mp8mql340sp4w-python3.8-hypothesis-5.30.0.drv
waiting for locks or build slots...
^Cerror: interrupted by the user

# changed propagatedBuildInputs -> requiredPythonModules in hypothesis/default.nix

[10:36:22] jon@jon-desktop /home/jon/projects/nixpkgs (requiredPythonModules)
$ nix-build -A python3Packages.hypothesis
these derivations will be built:
  /nix/store/zi6xgblclc0z4cb7211mp8mql340sp4w-python3.8-hypothesis-5.30.0.drv
```

it still evaluates to the same derivation

```
$ git diff -- pkgs/development/interpreters/python/
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 631aadc1a40..d645a70014c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -105,7 +105,16 @@ else
 let
   inherit (python) stdenv;

-  requiredPythonModules_ = computeRequiredPythonModules requiredPythonModules;
+  #
+  partitionedPropagatedInputs = lib.lists.partition (x: lib.hasAttr "pythonModule" x) propagatedBuildInputs;
+  propagatedPythonInputs = if lib.length partitionedPropagatedInputs.right > 0
+    then
+      lib.warn "Using propagatedBuildInputs for python modules has been deprecated" partitionedPropagatedInputs.right
+    else
+      [ ];
+  propagatedDerivationInputs = partitionedPropagatedInputs.wrong;
+
+  requiredPythonModules_ = computeRequiredPythonModules (requiredPythonModules ++ propagatedPythonInputs);

   self = toPythonModule (stdenv.mkDerivation ((builtins.removeAttrs attrs [
     "disabled" "checkPhase" "checkInputs" "doCheck" "doInstallCheck" "dontWrapPythonPrograms" "catchConflicts" "format" "requiredPythonModules"
@@ -157,7 +166,7 @@ let
     # Probably the solution is to keep using propagation in case packages,
     # and convert `buildPythonApplication` to first build the package, and then an environment
     # using `python.buildEnv` https://github.com/NixOS/nixpkgs/pull/16672.
-    propagatedBuildInputs = propagatedBuildInputs ++ requiredPythonModules_;
+    propagatedBuildInputs = propagatedDerivationInputs ++ requiredPythonModules_;

     # requiredPythonModules is also set
     requiredPythonModules = requiredPythonModules_;
```

I think it's getting emitted twice because hypothesis has an overrided version without doCheck in it's graph.

yep:
```
$ nix-build -E 'with import ./. {}; python3Packages.hypothesis.override { doCheck = false; }'
trace: warning: Using propagatedBuildInputs for python modules has been deprecated
/nix/store/zn3aba6qih82v0dm7qdb7cg1g8jm6ldm-python3.8-hypothesis-5.30.0
```
