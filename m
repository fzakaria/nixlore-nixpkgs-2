From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/37] wayland: fix static build
Date: Sun, 29 Aug 2021 17:59:36 +0000
Message-ID: <136107.patch.2f8e53c1c304@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/2f8e53c1c304ed4ee2b3b68933784a7e75f0c30b
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 65891fd1a48c..b9ffe80cc3d6 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -114,4 +114,12 @@ in {
     # it doesn’t like the --disable-shared flag
     stdenv = super.stdenv;
   };
+
+  wayland = super.wayland.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    postPatch = (old.postPatch or "") + ''
+      substituteInPlace meson.build \
+        --replace "subdir('tests')" ""
+    '';
+  });
 }
