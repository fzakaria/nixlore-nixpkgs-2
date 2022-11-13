From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages.magicl: mark as broken
Date: Sun, 13 Nov 2022 18:07:42 +0000
Message-ID: <201057.patch.4742b0b90f4a@nixpkgs.nixlore.dev>
In-Reply-To: <201057@nixpkgs.nixlore.dev>
References: <201057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201057/commits/4742b0b90f4a425175902caa50cde3178f0c7881
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently broken, should be fixed a bit later
see last comments in https://github.com/NixOS/nixpkgs/pull/200573

ZHF: #199919
---
 pkgs/development/lisp-modules-new/imported.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/imported.nix b/pkgs/development/lisp-modules-new/imported.nix
index 160eff9399a0..5620620188b2 100644
--- a/pkgs/development/lisp-modules-new/imported.nix
+++ b/pkgs/development/lisp-modules-new/imported.nix
@@ -46439,6 +46439,9 @@ in {
     });
     systems = [ "magicl" ];
     lispLibs = [ (getAttr "alexandria" pkgs) (getAttr "cffi" pkgs) (getAttr "cffi-libffi" pkgs) (getAttr "abstract-classes" pkgs) (getAttr "interface" pkgs) (getAttr "policy-cond" pkgs) ];
+    meta = {
+      broken = true;
+    };
   };
   magicl-examples = {
     pname = "magicl-examples";
