From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gnuradio3_8Packages.osmosdr: add missing framework on darwin
Date: Tue, 25 Oct 2022 00:41:06 +0000
Message-ID: <197639.patch.fffa532feb6c@nixpkgs.nixlore.dev>
In-Reply-To: <197639@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639/commits/fffa532feb6c72af742872f805fe7b8cb7400c65
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/gnuradio-modules/osmosdr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/gnuradio-modules/osmosdr/default.nix b/pkgs/development/gnuradio-modules/osmosdr/default.nix
index b0c7a43c8e4c..20fe12826671 100644
--- a/pkgs/development/gnuradio-modules/osmosdr/default.nix
+++ b/pkgs/development/gnuradio-modules/osmosdr/default.nix
@@ -1,4 +1,6 @@
 { lib
+, stdenv
+, darwin
 , mkDerivation
 , fetchgit
 , gnuradio
@@ -58,6 +60,9 @@ in mkDerivation {
   ] ++ lib.optionals (gnuradio.hasFeature "gr-ctrlport") [
     thrift
     python.pkgs.thrift
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.IOKit
+    darwin.apple_sdk.frameworks.Security
   ];
   cmakeFlags = [
     (if (gnuradio.hasFeature "python-support") then
