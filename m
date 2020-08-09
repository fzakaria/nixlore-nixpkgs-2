From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sun, 09 Aug 2020 14:59:52 +0000
Message-ID: <94891.r463880962@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#pullrequestreview-463880962
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are a few other small fixes that can be made:

```diff
diff --git a/pkgs/development/tools/haskell/dconf2nix/default.nix b/pkgs/development/tools/haskell/dconf2nix/default.nix
index 3bcd4e2e1f3..cbaa47b6556 100644
--- a/pkgs/development/tools/haskell/dconf2nix/default.nix
+++ b/pkgs/development/tools/haskell/dconf2nix/default.nix
@@ -5,7 +5,7 @@ let
     haskell.lib.justStaticExecutables
       (haskell.lib.overrideCabal haskellPackages.dconf2nix (oldAttrs: {
         maintainers = (oldAttrs.maintainers or []) ++ [
-          lib.maintainers.cdepillabout
+          lib.maintainers.gvolpe
         ];
       }));
 in
@@ -14,23 +14,19 @@ dconf2nix.overrideAttrs (oldAttrs: {
   passthru = (oldAttrs.passthru or {}) // {
     updateScript = ./update.sh;
 
-    # These tests can be run with the following command.  The tests access the
-    # network, so they cannot be run in the nix sandbox.  sudo is needed in
-    # order to change the sandbox option.
-    #
-    # $ sudo nix-build -A dconf2nix.passthru.tests --option sandbox relaxed
+    # These tests can be run with the following command.
     #
+    # $ nix-build -A dconf2nix.passthru.tests
     tests =
       runCommand
         "dconf2nix-tests"
         {
-          __noChroot = true;
           nativeBuildInputs = [
             dconf2nix
           ];
         }
         ''
-          dconf2nix -v
+          dconf2nix > $out
         '';
   };
 })
```

You don't need to run the tests with the relaxed sandbox, because it appears that just running `dconf2nix` produces output.  I'm assuming this is a good enough check to see if `dconf2nix` is compiled correctly, but if there is a better one please feel free to use it.

I've made sure that `dconf2nix` builds, the `update.sh` script works as expected, and the tests pass.  Once you make these above changes, this looks good and I will go ahead and merge it in!

_edit_: Oh, and usually other maintainers appreciate if you squash your commits, and make sure that the commit adding you as a maintainer comes before the commit where you add `dconf2nix`.
