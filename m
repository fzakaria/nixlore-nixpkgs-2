From: "wackbyte" <wackbyte@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgbrd-grabber: fix build
Date: Tue, 06 Dec 2022 21:24:06 +0000
Message-ID: <204863.patch.9a6d3fa43c34@nixpkgs.nixlore.dev>
In-Reply-To: <204863@nixpkgs.nixlore.dev>
References: <204863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204863/commits/9a6d3fa43c3426b57606768cffa95b6aa48bd974
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TypeScript v7.9.3 seems to have introduced a new compilation error. This patch is a simple workaround until it is updated upstream.
---
 .../graphics/imgbrd-grabber/default.nix           | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
index 5988627d401c..fd1af51e1444 100644
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ b/pkgs/applications/graphics/imgbrd-grabber/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , cmake
 , fetchFromGitHub
+, fetchpatch
 , wrapQtAppsHook
 , qtmultimedia
 , qttools
@@ -48,6 +49,16 @@ stdenv.mkDerivation rec {
 
   extraOutputsToLink = [ "doc" ];
 
+  patches = [
+    # fix a compilation error that was added in a recent version of TypeScript
+    # remove after updating to the next release
+    (fetchpatch {
+      url = "https://github.com/Bionus/imgbrd-grabber/commit/21a06657831fa4026a5ac7bbd879dc7ac13cb278.patch";
+      sha256 = "sha256-DAMk9Uvx7sqwTWLqb4Ghuh4JlLJloqrGnefMoVf5msQ=";
+      stripLen = 1;
+    })
+  ];
+
   postPatch = ''
     # the package.sh script provides some install helpers
     # using this might make it easier to maintain/less likely for the
@@ -71,6 +82,10 @@ stdenv.mkDerivation rec {
     sed "s|strict\": true|strict\": false|g" -i ./sites/tsconfig.json
   '';
 
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
   postInstall = ''
     # move the binaries to the share/Grabber folder so
     # some relative links can be resolved (e.g. settings.ini)
