From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/66] python3Packages.aiopinboard: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:12 +0000
Message-ID: <601992.patch.b41df177b00b@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/b41df177b00b9105d0876d8496a61cd9805cca35
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopinboard/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiopinboard/default.nix b/pkgs/development/python-modules/aiopinboard/default.nix
index d9be911d3a6c..ee230558dcf9 100644
--- a/pkgs/development/python-modules/aiopinboard/default.nix
+++ b/pkgs/development/python-modules/aiopinboard/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     yarl
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aresponses
     pytest-aiohttp
