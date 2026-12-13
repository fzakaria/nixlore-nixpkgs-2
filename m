From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/66] python3Packages.google-air-quality-api: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:36 +0000
Message-ID: <601992.patch.fa81dd59d11e@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/fa81dd59d11e6ecbbb2ea80fe610321477cbbfbd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-air-quality-api/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-air-quality-api/default.nix b/pkgs/development/python-modules/google-air-quality-api/default.nix
index fb137d552b54..689e463a1bc1 100644
--- a/pkgs/development/python-modules/google-air-quality-api/default.nix
+++ b/pkgs/development/python-modules/google-air-quality-api/default.nix
@@ -40,6 +40,8 @@ buildPythonPackage (finalAttrs: {
     mashumaro
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aioresponses
     pytest-aiohttp
