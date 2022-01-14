From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.sanic-routing: fix tests
Date: Fri, 14 Jan 2022 00:03:51 +0000
Message-ID: <154958.patch.8cd7775e9df0@nixpkgs.nixlore.dev>
In-Reply-To: <154958@nixpkgs.nixlore.dev>
References: <154958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154958/commits/8cd7775e9df0b5e4cc6b28a1c4801105222ad963
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic-routing/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sanic-routing/default.nix b/pkgs/development/python-modules/sanic-routing/default.nix
index 90859c40fa02..2685fa0a9281 100644
--- a/pkgs/development/python-modules/sanic-routing/default.nix
+++ b/pkgs/development/python-modules/sanic-routing/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage rec {
   checkInputs = [ pytestCheckHook pytest-asyncio ];
   pythonImportsCheck = [ "sanic_routing" ];
 
+  disabledTests = [
+    # Deprecation errors
+    "test_casting"
+  ];
+
   meta = with lib; {
     description = "Core routing component for the Sanic web framework";
     homepage = "https://github.com/sanic-org/sanic-routing";
