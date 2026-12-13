From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/66] python3Packages.aiohomekit: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:38 +0000
Message-ID: <601992.patch.2317f638f90f@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/2317f638f90fdec7561983745d5df45c41b49ce5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomekit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
index 66c198d1f9d7..ba8fe992fc4d 100644
--- a/pkgs/development/python-modules/aiohomekit/default.nix
+++ b/pkgs/development/python-modules/aiohomekit/default.nix
@@ -44,6 +44,8 @@ buildPythonPackage (finalAttrs: {
     zeroconf
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytestCheckHook
