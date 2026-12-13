From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:17:00 +0000
Message-ID: <601994.patch.cce333ec3755@nixpkgs.nixlore.dev>
In-Reply-To: <601994@nixpkgs.nixlore.dev>
References: <601994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601994/commits/cce333ec3755f1212f954972eab9d118cf892bba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index afe6113a4f1b..836946a0f152 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -102,6 +102,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "openai" ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     griffe
     inline-snapshot
