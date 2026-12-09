From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nixos-test-driver: fix version in pyproject.toml
Date: Wed, 09 Dec 2026 09:04:40 +0000
Message-ID: <599754.patch.e85d0cda61bd@nixpkgs.nixlore.dev>
In-Reply-To: <599754@nixpkgs.nixlore.dev>
References: <599754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599754/commits/e85d0cda61bd1bbf58518a39ae19259fa2bf974d
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 19f988ba87b4..ab4c5dba0294 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -10,6 +10,7 @@
   junit-xml,
   ptpython,
   pydantic,
+  pyprojectVersionPatchHook,
   pytest,
   python,
   ovmfvartool,
@@ -39,6 +40,10 @@ buildPythonApplication {
 
   src = ./src;
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     setuptools
   ];
