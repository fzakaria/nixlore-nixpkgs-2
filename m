From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added passthru tests
Date: Thu, 17 Aug 2023 11:00:20 +0000
Message-ID: <249724.patch.07afac881c8f@nixpkgs.nixlore.dev>
In-Reply-To: <249724@nixpkgs.nixlore.dev>
References: <249724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249724/commits/07afac881c8faa97614b60fe19f28d551b206f41
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/stig/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
index e9b3c696b4fd..61d42989705f 100644
--- a/pkgs/applications/networking/p2p/stig/default.nix
+++ b/pkgs/applications/networking/p2p/stig/default.nix
@@ -1,7 +1,9 @@
-{ lib 
+{ lib
 , stdenv
 , fetchFromGitHub
 , python3Packages
+, testers
+, stig
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -51,6 +53,12 @@ python3Packages.buildPythonApplication rec {
     "--deselect=tests/client_test/aiotransmission_test/rpc_test.py"
   ];
 
+  passthru.tests = testers.testVersion {
+    package = stig;
+    command = "stig -v";
+    version = "stig version ${version}";
+  };
+
   meta = with lib; {
     description = "TUI and CLI for the BitTorrent client Transmission";
     homepage = "https://github.com/rndusr/stig";
