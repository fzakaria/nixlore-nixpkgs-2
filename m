From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] merecat: add version test
Date: Thu, 08 Sep 2022 12:30:27 +0000
Message-ID: <190325.patch.ada312b3c41a@nixpkgs.nixlore.dev>
In-Reply-To: <190325@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325/commits/ada312b3c41a24dd8a5c78903a09281857fecb55
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/merecat/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/http/merecat/default.nix b/pkgs/servers/http/merecat/default.nix
index 6c3893958541..a71df96f6de2 100644
--- a/pkgs/servers/http/merecat/default.nix
+++ b/pkgs/servers/http/merecat/default.nix
@@ -5,6 +5,8 @@
 , pkg-config
 , libconfuse
 , libxcrypt
+, testers
+, merecat
 }:
 
 stdenv.mkDerivation rec {
@@ -29,6 +31,13 @@ stdenv.mkDerivation rec {
     libxcrypt
   ];
 
+  passthru.tests = {
+    testVersion = testers.testVersion {
+      package = merecat;
+      command = "merecat -V";
+    };
+  };
+
   meta = with lib; {
     description = "Small and made-easy HTTP/HTTPS server based on Jef Poskanzer's thttpd";
     homepage = "https://troglobit.com/projects/merecat/";
