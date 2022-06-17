From: "Jason Samsa" <jason.samsa@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oracle-instantclient: init at 19.10.0.0.0
Date: Fri, 17 Jun 2022 22:06:49 +0000
Message-ID: <178076.patch.0f90fbe05cec@nixpkgs.nixlore.dev>
In-Reply-To: <178076@nixpkgs.nixlore.dev>
References: <178076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178076/commits/0f90fbe05cec5a65a4d22dcbecabe1d21ee96ff2
X-GitHub-Login: jsamsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding aarch64-linux
---
 .../oracle-instantclient/default.nix          | 30 +++++++++++++++----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
index f5a414786ac3..6e48374c353f 100644
--- a/pkgs/development/libraries/oracle-instantclient/default.nix
+++ b/pkgs/development/libraries/oracle-instantclient/default.nix
@@ -24,8 +24,17 @@ let
   version = {
     x86_64-linux = "19.3.0.0.0";
     x86_64-darwin = "19.3.0.0.0";
+    aarch64-linux = "19.10.0.0.0";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
+  # path prefix doesn't correlate consistently with version number
+  path = {
+    x86_64-linux =  "193000";
+    x86_64-darwin = "193000";
+    aarch64-linux = "191000";
+  }.${stdenv.hostPlatform.system} or throwSystem;
+
+
   # hashes per component and architecture
   hashes = {
     x86_64-linux = {
@@ -35,6 +44,13 @@ let
       tools = "1q19blr0gz1c8bq0bnv1njzflrp03hf82ngid966xc6gwmqpkdsk";
       odbc = "1g1z6pdn76dp440fh49pm8ijfgjazx4cvxdi665fsr62h62xkvch";
     };
+    aarch64-linux = {
+      basic   = "1iis06fsf9w3y8jrzg0xzhsxmmfq2r4biyzcj0wnl0h1dlgyvn8c";
+      sdk     = "0b5kgwdp2z0fycms6z8p3bjps87wslhabn868cgwa57j48vn8npi";
+      sqlplus = "0i4zk32xh717dp7mplbq9zp7hr53f7j4fzd30bngh0p166534xw8";
+      tools   = "0hs7f1sik2jv4a8mjb4w9khlrqblxs90sim6kc7xqwi70w9k81p1";
+      odbc    = "0syyy03avhqpl5zsqn48dgcz78f677xsbxjfzhh13xyrmhh4ir2g";
+    };
     x86_64-darwin = {
       basic = "f4335c1d53e8188a3a8cdfb97494ff87c4d0f481309284cf086dc64080a60abd";
       sdk = "b46b4b87af593f7cfe447cfb903d1ae5073cec34049143ad8cdc9f3e78b23b27";
@@ -49,32 +65,34 @@ let
 
   # convert platform to oracle architecture names
   arch = {
+    aarch64-linux = "linux.arm64";
     x86_64-linux = "linux.x64";
     x86_64-darwin = "macos.x64";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   shortArch = {
+    aarch64-linux = "linux";
     x86_64-linux = "linux";
     x86_64-darwin = "mac";
   }.${stdenv.hostPlatform.system} or throwSystem;
 
   # calculate the filename of a single zip file
-  srcFilename = component: arch: version: rel:
-    "instantclient-${component}-${arch}-${version}" +
+  srcFilename = component: arch: version: path: rel:
+    "${path}/instantclient-${component}-${arch}-${version}" +
     (optionalString (rel != "") "-${rel}") +
-    (optionalString (arch == "linux.x64" || arch == "macos.x64") "dbru") + # ¯\_(ツ)_/¯
+    (optionalString (arch == "linux.x64" || arch == "linux.arm64" || arch == "macos.x64") "dbru") + # ¯\_(ツ)_/¯
     ".zip";
 
   # fetcher for the non clickthrough artifacts
   fetcher = srcFilename: hash: fetchurl {
-    url = "https://download.oracle.com/otn_software/${shortArch}/instantclient/193000/${srcFilename}";
+    url = "https://download.oracle.com/otn_software/${shortArch}/instantclient/${srcFilename}";
     sha256 = hash;
   };
 
   # assemble srcs
   srcs = map
     (component:
-      (fetcher (srcFilename component arch version rels.${component} or "") hashes.${component} or ""))
+      (fetcher (srcFilename component arch version path rels.${component} or "") hashes.${component} or ""))
     components;
 
   pname = "oracle-instantclient";
@@ -127,7 +145,7 @@ stdenv.mkDerivation {
     '';
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
     maintainers = with maintainers; [ flokli ];
     hydraPlatforms = [ ];
   };
