From: "Vincent Haupert" <vincent@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] envoy: obtain commit hash through `git rev-parse HEAD`
Date: Sat, 25 Mar 2023 13:33:45 +0000
Message-ID: <223069.patch.e6625d599386@nixpkgs.nixlore.dev>
In-Reply-To: <223069@nixpkgs.nixlore.dev>
References: <223069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223069/commits/e6625d599386409a7a604670608a454ba950d028
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/envoy/default.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
index db040f8a2080..2bed890ceef2 100644
--- a/pkgs/servers/http/envoy/default.nix
+++ b/pkgs/servers/http/envoy/default.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , stdenv
 , cmake
+, git
 , gn
 , go
 , jdk
@@ -18,30 +19,23 @@
 , wasmRuntime ? "wamr"
 }:
 
-let
-  srcVer = {
-    # We need the commit hash, since Bazel stamps the build with it.
-    # However, the version string is more useful for end-users.
-    # These are contained in a attrset of their own to make it obvious that
-    # people should update both.
-    version = "1.25.1";
-    rev = "bae2e9d642a6a8ae6c5d3810f77f3e888f0d97da";
-  };
-in
 buildBazelPackage rec {
   pname = "envoy";
-  inherit (srcVer) version;
+  version = "1.25.1";
   bazel = bazel_5;
   src = fetchFromGitHub {
     owner = "envoyproxy";
     repo = "envoy";
-    inherit (srcVer) rev;
+    rev = "v${version}";
     sha256 = "sha256-qA3+bta2vXGtAYX3mg+CmSIEitk4576JQB/QLPsj9Vc=";
 
+    # We need the commit hash, since Bazel stamps the build with it
+    leaveDotGit = true;
     postFetch = ''
       chmod -R +w $out
       rm $out/.bazelversion
-      echo ${srcVer.rev} > $out/SOURCE_VERSION
+      ${lib.getExe git} -C $out rev-parse HEAD > $out/SOURCE_VERSION
+      rm -r $out/.git
     '';
   };
 
