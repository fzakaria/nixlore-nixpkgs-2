From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.clickhouse-connect: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:30 +0000
Message-ID: <257527.patch.2787e1e57d69@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/2787e1e57d692b36b6c4a43a3628c743f1a12bc6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clickhouse-connect/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/clickhouse-connect/default.nix b/pkgs/development/python-modules/clickhouse-connect/default.nix
index e2a2915fe38b..e6efbbb73026 100644
--- a/pkgs/development/python-modules/clickhouse-connect/default.nix
+++ b/pkgs/development/python-modules/clickhouse-connect/default.nix
@@ -63,6 +63,9 @@ buildPythonPackage rec {
     "clickhouse_connect"
     "clickhouse_connect.driverc.buffer"
     "clickhouse_connect.driverc.dataconv"
+  ];
+  pythonImportsExtrasCheck = [
+    # requires numpy
     "clickhouse_connect.driverc.npconv"
   ];
 
