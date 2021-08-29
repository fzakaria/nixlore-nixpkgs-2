From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/37] libinput: fix static build
Date: Sun, 29 Aug 2021 17:59:53 +0000
Message-ID: <136107.patch.579145685a63@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/579145685a631ed3c358d0e7504bd548e08b2815
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index b920680496ce..1e833fb94d4b 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -194,6 +194,13 @@ in rec {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
 
+  libinput = super.libinput.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      super.mesonShlibsToStaticHook
+    ];
+  });
+
   libselinux = (super.libselinux.override {
     fts = super.musl-fts;
     enablePython = false;
