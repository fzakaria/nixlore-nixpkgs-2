From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] mathematical: remove failglob
Date: Mon, 25 Oct 2021 13:45:12 +0000
Message-ID: <142860.patch.0646171293d3@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/0646171293d3627dd8f89820a84d480081675bae
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 64b9d9ca4c22..0ae70f71bf22 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -381,8 +381,7 @@ in
       # Reduce output size by a lot, and remove some unnecessary references.
       # The ext directory should only be required at build time, so
       # can be deleted now.
-      rm -r $out/${ruby.gemPath}/gems/mathematical-${attrs.version}/ext \
-            $out/${ruby.gemPath}/extensions/*/*/mathematical-${attrs.version}/gem_make.out
+      rm -r $out/${ruby.gemPath}/gems/mathematical-${attrs.version}/ext
     '';
 
     # For some reason 'mathematical.so' is missing cairo, glib, and
