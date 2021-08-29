From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/37] libwacom: fix static build
Date: Sun, 29 Aug 2021 17:59:54 +0000
Message-ID: <136107.patch.734a9416f0eb@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/734a9416f0eb8b301ab004aacf72e82b687509fc
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 1e833fb94d4b..f31d3ffd2392 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -214,6 +214,13 @@ in rec {
     ];
   });
 
+  libwacom = super.libwacom.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
+      super.mesonShlibsToStaticHook
+    ];
+  });
+
   libxkbcommon = super.libxkbcommon.overrideAttrs (old: {
     NIX_MESON_DEPENDENCY_STATIC = true;
   });
