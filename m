From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/66] python3Packages.aiohttp-client-cache: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:45 +0000
Message-ID: <601992.patch.f368be142579@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/f368be142579d4c0d824bfe4c0fda885745a2214
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aiohttp-client-cache/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
index 18b2d92744f5..5baaa9d8ac84 100644
--- a/pkgs/development/python-modules/aiohttp-client-cache/default.nix
+++ b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
@@ -61,6 +61,8 @@ buildPythonPackage rec {
     sqlite = [ aiosqlite ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     faker
     pytest-asyncio
