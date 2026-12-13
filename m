From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/66] python3Packages.aiointercept: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:55 +0000
Message-ID: <601992.patch.3fc6aa192587@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/3fc6aa192587a8d3de2fb40771b289be699c36ea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiointercept/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiointercept/default.nix b/pkgs/development/python-modules/aiointercept/default.nix
index e6e5a4353e4a..d28df7d1545a 100644
--- a/pkgs/development/python-modules/aiointercept/default.nix
+++ b/pkgs/development/python-modules/aiointercept/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage (finalAttrs: {
     "aiointercept.pytest_plugin"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     ddt
     httpx
