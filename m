From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/66] python3Packages.google-health-api: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:30 +0000
Message-ID: <601992.patch.7b48f89bf551@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/7b48f89bf551447fdd989c47f981a2090aa8ca50
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-health-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-health-api/default.nix b/pkgs/development/python-modules/google-health-api/default.nix
index 7c1a4a217fba..797cf8b2997f 100644
--- a/pkgs/development/python-modules/google-health-api/default.nix
+++ b/pkgs/development/python-modules/google-health-api/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies.webhook = [ cryptography ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     cryptography
     pytest-aiohttp
