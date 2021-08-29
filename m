From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/37] glib: fix static build
Date: Sun, 29 Aug 2021 17:59:38 +0000
Message-ID: <136107.patch.3e1b9471379e@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/3e1b9471379e2a21d253d4447788f8652bdcb762
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 1ea81afcf7f8..148f3740395c 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -93,6 +93,10 @@ in {
     gssSupport = false;
   };
 
+  glib = super.glib.overrideAttrs (old: {
+    NIX_MESON_DEPENDENCY_STATIC = true;
+  });
+
   libselinux = (super.libselinux.override {
     fts = super.musl-fts;
     enablePython = false;
