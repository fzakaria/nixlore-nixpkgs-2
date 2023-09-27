From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.coredis: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:33 +0000
Message-ID: <257527.patch.16148a2e3e5b@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/16148a2e3e5ba9b82e4e4f7edf0a4df629111537
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coredis/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 9185fe48bb9d..7b4eb5347a6d 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -3,6 +3,8 @@
 , buildPythonPackage
 , deprecated
 , fetchFromGitHub
+, typing-extensions
+, packaging
 , pympler
 , pytest-asyncio
 , pytestCheckHook
@@ -33,6 +35,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     async-timeout
     deprecated
+    typing-extensions
+    packaging
     pympler
     wrapt
   ];
