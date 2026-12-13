From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/66] python3Packages.dio-chacon-wifi-api: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:17 +0000
Message-ID: <601992.patch.a53c298df7c8@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/a53c298df7c81739232af735c3948746d5589e6f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dio-chacon-wifi-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dio-chacon-wifi-api/default.nix b/pkgs/development/python-modules/dio-chacon-wifi-api/default.nix
index 754e73f08d45..e0647268717f 100644
--- a/pkgs/development/python-modules/dio-chacon-wifi-api/default.nix
+++ b/pkgs/development/python-modules/dio-chacon-wifi-api/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
 
   dependencies = [ aiohttp ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aioresponses
     pytest-aiohttp
