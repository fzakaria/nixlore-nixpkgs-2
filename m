From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/66] gpodder: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:53 +0000
Message-ID: <601992.patch.0507b4174922@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/0507b41749226dfe829d4dddca439b60df698828
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpodder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index 9e492163ed0a..e2cfa85cfeb1 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -50,6 +50,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     adwaita-icon-theme
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     minimock
     pytest
