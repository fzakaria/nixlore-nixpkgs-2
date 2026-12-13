From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/66] python3Packages.pyshacl: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:12:43 +0000
Message-ID: <601992.patch.af62d0ee993d@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/af62d0ee993dca127cf5c89700c7b919271b1337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyshacl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyshacl/default.nix b/pkgs/development/python-modules/pyshacl/default.nix
index b3496f4ed0c7..7982c373e566 100644
--- a/pkgs/development/python-modules/pyshacl/default.nix
+++ b/pkgs/development/python-modules/pyshacl/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage (finalAttrs: {
     oxigraph = [ pyoxigraph ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-cov-stub
     pytestCheckHook
