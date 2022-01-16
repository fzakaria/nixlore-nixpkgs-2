From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Address PR comments (5)
Date: Sun, 16 Jan 2022 22:22:25 +0000
Message-ID: <155269.patch.69373ebac5ac@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269/commits/69373ebac5acf1f6d2c5197ad9d59208b58b28fb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/socketio-client/default.nix | 4 +++-
 pkgs/development/python-modules/socketio-client/update.sh   | 0
 2 files changed, 3 insertions(+), 1 deletion(-)
 delete mode 100755 pkgs/development/python-modules/socketio-client/update.sh

diff --git a/pkgs/development/python-modules/socketio-client/default.nix b/pkgs/development/python-modules/socketio-client/default.nix
index 383602d5a979..1a770fc36581 100644
--- a/pkgs/development/python-modules/socketio-client/default.nix
+++ b/pkgs/development/python-modules/socketio-client/default.nix
@@ -29,7 +29,9 @@ buildPythonPackage rec {
   # Perform networking tests.
   doCheck = false;
 
-  passthru.updateScript = ./update.sh;
+  pythonImportsCheck = [
+    "socketIO_client"
+  ];
 
   meta = with lib; {
     description = "A socket.io client library for protocol 1.x";
diff --git a/pkgs/development/python-modules/socketio-client/update.sh b/pkgs/development/python-modules/socketio-client/update.sh
deleted file mode 100755
index e69de29bb2d1..000000000000
