From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] eclipses.plugins.drools: add runtime
Date: Sun, 02 Jan 2022 19:15:49 +0000
Message-ID: <153244.patch.be565e2fb21f@nixpkgs.nixlore.dev>
In-Reply-To: <153244@nixpkgs.nixlore.dev>
References: <153244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153244/commits/be565e2fb21fda2350b5f5895d832953153e0c9d
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/plugins.nix | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 047c551f726b..18f25202d8b2 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -379,8 +379,10 @@ rec {
     name = "drools-${version}";
     version = "7.17.0.Final";
 
+    srcUrl = "https://download.jboss.org/drools/release/${version}/droolsjbpm-tools-distribution-${version}.zip";
+
     src = fetchzip {
-      url = "https://download.jboss.org/drools/release/${version}/droolsjbpm-tools-distribution-${version}.zip";
+      url = srcUrl;
       hash = "sha512-dWTS72R2VRgGnG6JafMwZ+wd+1e13pil0SAz2HDMXUmtgYa9iLLtma3SjcDJeWdOoblzWHRu7Ihblx3+Ogb2sQ==";
       postFetch = ''
         # update site is a couple levels deep, alongside some other irrelevant stuff
@@ -392,6 +394,26 @@ rec {
       '';
     };
 
+    #the plugin's preferences must be configured to point to this
+    #recommended mechanism to make it available is by setting
+    #environment.etc.droolsruntime.source = eclipses.plugins.drools.runtime;
+    #in configuration.nix
+    runtime = fetchzip {
+      url = srcUrl;
+      sha512 = "17id5biqgfjxv7qfjx4i6x1dkp4b2lsr42sgxyy8dp71ankajjiwhz499wmyl869873n1kgz790la04jya8b0nkdqsq4vyr3i591l07";
+      postFetch = ''
+        chmod go-w $out;
+
+        #runtime is comingled with update site, separate it out as above
+        cd $out;
+        find . -type f -not -path ./binaries/\* -exec rm {} \;
+        rm -rf binaries/org.drools.updatesite;
+        rmdir sources;
+        mv binaries/* .;
+        rmdir binaries;
+      '';
+    };
+
     meta = with lib; {
       homepage = "https://www.drools.org/";
       description = "Drools is a Business Rules Management System (BRMS) solution";
