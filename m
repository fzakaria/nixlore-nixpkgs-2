From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.ripe-atlas-cousteau: adjust python-socketio input
Date: Mon, 19 Dec 2022 09:14:35 +0000
Message-ID: <206825.patch.38ddf5a423de@nixpkgs.nixlore.dev>
In-Reply-To: <206825@nixpkgs.nixlore.dev>
References: <206825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206825/commits/38ddf5a423de63c14b9816bc6a28c055d908edbd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ripe-atlas-cousteau/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
index 730560a00821..34b22109d8e4 100644
--- a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     python-dateutil
     requests
     python-socketio
-  ];
+  ] ++ python-socketio.optional-dependencies.client;
 
   checkInputs = [
     pytestCheckHook
