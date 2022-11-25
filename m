From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] organicmaps: add updateScript
Date: Fri, 25 Nov 2022 10:49:52 +0000
Message-ID: <202828.patch.4f62b4d9c9d3@nixpkgs.nixlore.dev>
In-Reply-To: <202828@nixpkgs.nixlore.dev>
References: <202828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202828/commits/4f62b4d9c9d3c46815f63fbfd1c21ede616630ef
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/organicmaps/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index 639f1d4773c1..668db755bd5f 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -15,6 +15,8 @@
 , zlib
 , icu
 , freetype
+
+, nix-update-script
 }:
 
 mkDerivation rec {
@@ -62,6 +64,13 @@ mkDerivation rec {
     bash ./configure.sh
   '';
 
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = pname;
+      versionRegex = "(.*)-android";
+    };
+  };
+
   meta = with lib; {
     # darwin: "invalid application of 'sizeof' to a function type"
     broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
