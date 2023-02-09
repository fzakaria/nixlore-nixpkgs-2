From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gallia: relax msgspec constraint
Date: Thu, 09 Feb 2023 11:05:06 +0000
Message-ID: <215490.patch.bdf3a9e1cfe6@nixpkgs.nixlore.dev>
In-Reply-To: <215490@nixpkgs.nixlore.dev>
References: <215490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215490/commits/bdf3a9e1cfe65c1f35bd50e32f42a592e3028b9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gallia/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index 6c83a01ef0bb..438c22f0046c 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -17,8 +17,13 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-McHzHK404kDB992T2f84dZHDxujpPIz4qglYMmv3kTw=";
   };
 
+  pythonRelaxDeps = [
+    "msgspec"
+  ];
+
   nativeBuildInputs = with python3.pkgs; [
     poetry-core
+    pythonRelaxDepsHook
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
