From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Fri, 27 Aug 2021 16:22:37 +0000
Message-ID: <89787.c907321533@nixpkgs.nixlore.dev>
In-Reply-To: <89787@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#issuecomment-907321533
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * Rebase: This branch is relatively old for not having any merge conflicts! I don't think I need to rebase yet though.

:+1:

>   * Closure size: Yes, let's go smaller. I don't know what folks would prefer to do, but I would be okay with putting e.g. `relpipe.in-csv` in there. Do we just make an attrset and merge it into the symlink farm? This seems like a nice feature that doesn't have to block this PR.

I don't understand the idea, but it'd be nice if you'd allow overriding the derivation in a way that will enable saving some closure size for those who wish so, with this change:

```diff
diff --git i/pkgs/tools/text/relpipe/default.nix w/pkgs/tools/text/relpipe/default.nix
index e0603972e92..1f66803413d 100644
--- i/pkgs/tools/text/relpipe/default.nix
+++ w/pkgs/tools/text/relpipe/default.nix
@@ -1,5 +1,19 @@
-{ lib, stdenv, fetchhg, cmake, pkg-config, installShellFiles, symlinkJoin
-, xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:
+{ lib
+, stdenv
+, fetchhg
+, cmake
+, pkg-config
+, installShellFiles
+, symlinkJoin
+, xercesc
+, libxmlxx
+, guile_2_2
+, unixODBC
+, python36
+, libjack2
+# Use attribute names strings to disable modules
+, disabledModules ? []
+}:
 
 # Build instructions: https://relational-pipes.globalcode.info/v_0/release-v0.16.xhtml
 let
@@ -37,6 +51,7 @@ let
 
   # Our ordering here loosely follows upstream build order, but Nix frees us
   # from following it strictly.
+  availableModules = {
   lib-common = mkRelPipe {
     pname = "lib-common";
     hash = "18s6nq0n1vn12p1akar12ki18fjp0s3y9vzs87wcdj3dk7v4z7dx";
@@ -185,11 +200,9 @@ let
     hash = "16q9ck2qwyy8f7yqcaab1dicwav325cmajqah9q89xrlkjx3mq2j";
     deps = [ lib-cli lib-common lib-reader libjack2 ];
   };
+  };
 in symlinkJoin {
   name = "relpipe-${version}";
-  paths = [
-    in-fstab in-cli in-xml in-xmltable in-csv in-recfile in-filesystem in-jack
-    tr-cut tr-grep tr-sed tr-awk tr-scheme tr-sql tr-python tr-validator
-    out-nullbyte out-ods out-tabular out-xml out-csv out-asn1 out-recfile out-jack
-  ];
+
+  paths = builtins.attrValues (builtins.removeAttrs availableModules disabledModules);
 }
```

It's a personal and common preference of mine and a lot of others to use 1 input per line, at the beginning of derivation.

>     * Python version: `relpipe-tr-python` is hardcoded upstream to build against Python 3.6 alone. This can probably be patched later in another PR, if we need more flexibility. I already tried the simple obvious tricks for making the build instructions more flexible, but they did not work.

Not a blocker IMO too.
