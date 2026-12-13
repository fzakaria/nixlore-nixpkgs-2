From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/66] python3Packages.aioptdevices: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:44 +0000
Message-ID: <601992.patch.d51c2804f36c@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/d51c2804f36ce3b750ac5171d434f17454c31c91
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioptdevices/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
index 7e0a5dcb46b8..646a2ab24c61 100644
--- a/pkgs/development/python-modules/aioptdevices/default.nix
+++ b/pkgs/development/python-modules/aioptdevices/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage (finalAttrs: {
     orjson
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytest-asyncio
