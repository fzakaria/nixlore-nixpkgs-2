From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/66] python3Packages.pysmartyplants: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:04 +0000
Message-ID: <601992.patch.034f0551279f@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/034f0551279fd509014ddfb16b2303628cc751d0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmartyplants/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysmartyplants/default.nix b/pkgs/development/python-modules/pysmartyplants/default.nix
index 3b621227a28f..0dd682fa728a 100644
--- a/pkgs/development/python-modules/pysmartyplants/default.nix
+++ b/pkgs/development/python-modules/pysmartyplants/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ aiohttp ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytestCheckHook
