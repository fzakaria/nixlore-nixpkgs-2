From: "Stephen Checkoway" <s@pahtak.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psych: add libyaml as build input
Date: Sat, 28 Jan 2023 23:23:00 +0000
Message-ID: <213245.patch.cd7476bac941@nixpkgs.nixlore.dev>
In-Reply-To: <213245@nixpkgs.nixlore.dev>
References: <213245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213245/commits/cd7476bac9412582c16d6d45e992844e755c94bb
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with version 5, psych no longer bundles libyaml
(https://github.com/ruby/psych/releases/tag/v5.0.0) and the psych gem
cannot be built.

This adds libyaml as a build input.
---
 pkgs/development/ruby-modules/gem-config/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 1a95520b9273..9f2e8dbfcd11 100644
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
@@ -544,6 +544,10 @@ in
     ];
   };
 
+  psych = attrs: {
+    buildInputs = [ libyaml ];
+  };
+
   puma = attrs: {
     buildInputs = [ openssl ];
   };
