From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/66] python3Packages.anthropic: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:50 +0000
Message-ID: <601992.patch.3052399b0255@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/3052399b025591de95f504cdcf7b398552c92c31
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index a7e652a125a9..d3d8d1ca5c4b 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -83,6 +83,8 @@ buildPythonPackage (finalAttrs: {
     vertex = [ google-auth ] ++ google-auth.optional-dependencies.requests;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     dirty-equals
     http-snapshot
