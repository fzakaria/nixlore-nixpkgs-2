From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/66] python3Packages.nibabel: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:48 +0000
Message-ID: <601992.patch.5cd90504dc29@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/5cd90504dc292be90952855d7d67cc71d3717cf5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index ae8c93a4d742..d1adff7b8a87 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -66,6 +66,8 @@ buildPythonPackage (finalAttrs: {
     zstd = lib.optionals (pythonOlder "3.14") [ backports-zstd ];
   });
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     addBinToPathHook
     gitMinimal
