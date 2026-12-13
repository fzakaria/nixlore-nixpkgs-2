From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/66] python3Packages.python-citybikes: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:00 +0000
Message-ID: <601992.patch.f955e1bfc121@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/f955e1bfc121ffb2f64e04257ce2b10d2595090c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-citybikes/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-citybikes/default.nix b/pkgs/development/python-modules/python-citybikes/default.nix
index dcba98e7295f..efb3b3cf46f4 100644
--- a/pkgs/development/python-modules/python-citybikes/default.nix
+++ b/pkgs/development/python-modules/python-citybikes/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "citybikes" ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytest-asyncio
