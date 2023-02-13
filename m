From: "Agatha Lovelace" <agatha@technogothic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] image_optim: remove unused output binaries
Date: Mon, 13 Feb 2023 17:53:27 +0000
Message-ID: <216199.patch.bdd3dc5aa843@nixpkgs.nixlore.dev>
In-Reply-To: <216199@nixpkgs.nixlore.dev>
References: <216199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216199/commits/bdd3dc5aa8435b66f14636550223a9b3a50e534d
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes image_optim not being able to use any of the provided executables
(as long as the optional dependencies are provided instead); Reduces
file size
---
 .../ruby-modules/gem-config/default.nix       | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index b6b1bb4b5d08..50b7d6279e7d 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -364,6 +364,27 @@ in
     buildInputs = [ libidn ];
   };
 
+  # Clean up vendor binaries for other platforms
+  image_optim_pack = attrs:
+    let
+      vendor_path = "$out/${ruby.gemPath}/gems/image_optim_pack-${attrs.version}/vendor";
+    in if stdenv.system == "x86_64-linux" then {
+      postInstall = ''
+        rm -rf ${vendor_path}/darwin-x86_64
+        rm -rf ${vendor_path}/linux-i686
+      '';
+    } else if stdenv.system == "i686-linux" then {
+      postInstall = ''
+        rm -rf ${vendor_path}/darwin-x86_64
+        rm -rf ${vendor_path}/linux-x86_64
+      '';
+    } else if stdenv.system == "x86_64-darwin" then {
+      postInstall = ''
+        rm -rf ${vendor_path}/linux-x86_64
+        rm -rf ${vendor_path}/linux-i686
+      '';
+    } else { };
+
   # disable bundle install as it can't install anything in addition to what is
   # specified in pkgs/applications/misc/jekyll/Gemfile anyway. Also do chmod_R
   # to compensate for read-only files in site_template in nix store.
