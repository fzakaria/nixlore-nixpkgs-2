From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mlflow: mark insecure
Date: Thu, 30 Mar 2023 01:06:21 +0000
Message-ID: <223828.patch.744c81ef1c44@nixpkgs.nixlore.dev>
In-Reply-To: <223828@nixpkgs.nixlore.dev>
References: <223828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223828/commits/744c81ef1c44531101665d14d6a3d0232d95ff21
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 59aa62baf70f..acce882d87c7 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -84,5 +84,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/mlflow/mlflow/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ tbenst ];
+    knownVulnerabilities = [
+      "CVE-2023-1176"
+      "CVE-2023-1177"
+    ];
   };
 }
