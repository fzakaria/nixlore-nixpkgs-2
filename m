From: "Stephen Checkoway" <s@pahtak.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] psych: add libyaml as build input
Date: Fri, 05 May 2023 21:27:13 +0000
Message-ID: <230203.patch.5cf59d2a4f42@nixpkgs.nixlore.dev>
In-Reply-To: <230203@nixpkgs.nixlore.dev>
References: <230203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230203/commits/5cf59d2a4f4212731caa47de6589eb51c40e2b62
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with version 5, psych no longer bundles libyaml
(https://github.com/ruby/psych/releases/tag/v5.0.0) and the psych gem
cannot be built.

This adds libyaml as a build input.

(cherry picked from commit cd7476bac9412582c16d6d45e992844e755c94bb)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 236570be0dcf..30b67293bb46 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -26,7 +26,7 @@
 , file, libvirt, glib, vips, taglib, libopus, linux-pam, libidn, protobuf, fribidi, harfbuzz
 , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook, atk
 , bundler, libsass, libexif, libselinux, libsepol, shared-mime-info, libthai, libdatrie
-, CoreServices, DarwinTools, cctools, libtool, discount, exiv2, libmaxminddb
+, CoreServices, DarwinTools, cctools, libtool, discount, exiv2, libmaxminddb, libyaml
 }@args:
 
 let
@@ -541,6 +541,10 @@ in
     ];
   };
 
+  psych = attrs: {
+    buildInputs = [ libyaml ];
+  };
+
   puma = attrs: {
     buildInputs = [ openssl ];
   };
