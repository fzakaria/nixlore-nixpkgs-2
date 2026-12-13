From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/66] python3Packages.datastar-py: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:15 +0000
Message-ID: <601992.patch.2ffba9899f82@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/2ffba9899f82a5bd116649ac0dc5ec033d2cddd5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datastar-py/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/datastar-py/default.nix b/pkgs/development/python-modules/datastar-py/default.nix
index 6ce4a9d85de0..6b21eea14638 100644
--- a/pkgs/development/python-modules/datastar-py/default.nix
+++ b/pkgs/development/python-modules/datastar-py/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "datastar_py" ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     anyio
     django
