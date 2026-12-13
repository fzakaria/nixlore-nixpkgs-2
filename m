From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/66] python3Packages.sanic-cors: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:28 +0000
Message-ID: <601992.patch.b92bdb24e558@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/b92bdb24e558249c7db5ec00d518eae18f6f9aa0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic-cors/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sanic-cors/default.nix b/pkgs/development/python-modules/sanic-cors/default.nix
index f904d9310809..1c52a1074e9b 100644
--- a/pkgs/development/python-modules/sanic-cors/default.nix
+++ b/pkgs/development/python-modules/sanic-cors/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage (finalAttrs: {
     sanic
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytestCheckHook
     sanic-testing
