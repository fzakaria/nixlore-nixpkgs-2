From: "Silas Davis" <silas.davis@monax.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Intellij Idea: depend on system Go debugger delve
Date: Sat, 27 Aug 2022 11:01:39 +0000
Message-ID: <188488.patch.b7399cd9bb16@nixpkgs.nixlore.dev>
In-Reply-To: <188488@nixpkgs.nixlore.dev>
References: <188488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188488/commits/b7399cd9bb16257200bb9fcaa79e61b226109e2a
X-GitHub-Login: silasdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the size of the overall Intellij Idea build and after discussion
with @Mic92 we thought it was reasonable to make idea depend on the
NixOS-packaged version of the Go debugger delve, even though it is only
needed when using the Go plugin.

This is accomplished by setting `dlv.path` (see this comment on the
Jetbrains issue tracker for reference:
https://youtrack.jetbrains.com/issue/GO-11782/Run-Targets-Debugging-in-a-remote-Docker-container-on-Apple-Silicon-fails#focus=Comments-27-5280341.0-0) which instructs intellij to use a custom `dlv` binary (i.e. not the one which is bundled with Goland or downloaded by the Plugin which requires various linking fixes.

Note: this patch leaves the existing the postFixup block from the Goland
build which patches the bundled `dlv`. For Goland the patching approach
has the modest benefits of:

1. Not showing a popup balloon popup when debugging saying 'using custom dlv...`

2. Guaranteeing Goland is given access to the exact version of delve with which
   it is bundled.

1 is a fairly minor inconvenience, and in the case of 2 I think delve is reasonably
  stable at this point so is unlikely to cause a problem.

It would be possible to use the system `dlv` for Goland and the Go
plugin if consistency is preferred.

Signed-off-by: Silas Davis <silas.davis@monax.io>
---
 maintainers/maintainer-list.nix                 | 10 ++++++++++
 pkgs/applications/editors/jetbrains/default.nix | 10 ++++++++++
 2 files changed, 20 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a5643d3039bb..7bc15826b602 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12032,6 +12032,16 @@
       fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5";
     }];
   };
+  silasdavis = {
+    name = "Silas Davis";
+    email = "nix@silasdavis.net";
+    matrix = "@silasdavis:one.ems.host";
+    github = "silasdavis";
+    githubId = 99715;
+    keys = [{
+      fingerprint = "B32B 47E3 1B54 4D1F 37FD  EC14 A611 84BC 079C 32DD";
+    }];
+  };
   simarra = {
     name = "simarra";
     email = "loic.martel@protonmail.com";
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 3ec39fa071fd..fbb355a41fdc 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -5,6 +5,7 @@
 , maven
 , autoPatchelfHook
 , libdbusmenu
+, delve
 , vmopts ? null
 }:
 
@@ -135,6 +136,15 @@ let
         maintainers = with maintainers; [ edwtjo gytis-ivaskevicius steinybot AnatolyPopov ];
         platforms = ideaPlatforms;
       };
+    }).overrideAttrs (attrs: {
+      postFixup = (attrs.postFixup or "") + lib.optionalString stdenv.isLinux ''
+        cat >> $out/$pname/bin/idea.properties << EOL
+
+        # The delve Go debugger is packaged with Goland/the Go plugin, but the binary is not correctly linked for NixOS.
+        # This instructs Idea to use the system version of delve instead.
+        dlv.path=${delve}/bin/dlv
+        EOL
+      '';
     });
 
   buildMps = { pname, version, src, license, description, wmClass, product, ... }:
