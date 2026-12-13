From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/66] python3Packages.haveniaq: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:05 +0000
Message-ID: <601992.patch.1aeca55abab1@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/1aeca55abab18e86414ede1310add02f91860ed5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/haveniaq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/haveniaq/default.nix b/pkgs/development/python-modules/haveniaq/default.nix
index 9f898612c209..ff6126957fc4 100644
--- a/pkgs/development/python-modules/haveniaq/default.nix
+++ b/pkgs/development/python-modules/haveniaq/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ aiohttp ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytest-asyncio
