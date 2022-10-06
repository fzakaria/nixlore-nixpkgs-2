From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] minetestPackages: expose in packages.json
Date: Thu, 06 Oct 2022 12:36:39 +0000
Message-ID: <194749.patch.ec036a7f6286@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/ec036a7f628669f42d2174c0e2b7e2e7c91747ab
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/packages-config.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index fa99c0eead85..9c6534773a19 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -48,5 +48,15 @@
 
     # This is an alias which we disallow by default; explicitly allow it
     emacs28Packages = emacs28.pkgs;
+
+    # FIXME: if minetestPackages uses callPackage anywhere, this will not work. Why?
+    minetestPackages = {
+      # ContentDB packages are scoped by author
+      contentDB = recurseIntoAttrs
+        (lib.mapAttrs
+          (_: set: recurseIntoAttrs set)
+          super.minetestPackages.contentDB);
+      extraPackages = recurseIntoAttrs super.minetestPackages.extraPackages;
+    };
   };
 }
