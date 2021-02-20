From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pcsctools: temporarily remove the gscriptor binary
Date: Sat, 20 Feb 2021 12:58:12 +0000
Message-ID: <113775.patch.bf022ea95cdf@nixpkgs.nixlore.dev>
In-Reply-To: <113775@nixpkgs.nixlore.dev>
References: <113775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113775/commits/bf022ea95cdfb55b196f73865178a557f1b5b9a8
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on perlPackages.GlibObjectIntrospection, which is broken and prevents the whole pcsctools package from building. However, the other tools in pcsctools should still work.
---
 pkgs/tools/security/pcsctools/default.nix | 7 +++++--
 pkgs/top-level/perl-packages.nix          | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pcsctools/default.nix b/pkgs/tools/security/pcsctools/default.nix
index 5b194dbe303d..700481823919 100644
--- a/pkgs/tools/security/pcsctools/default.nix
+++ b/pkgs/tools/security/pcsctools/default.nix
@@ -20,8 +20,11 @@ in stdenv.mkDerivation rec {
   postInstall = ''
     wrapProgram $out/bin/scriptor \
       --set PERL5LIB "${with perlPackages; makePerlPath [ pcscperl ]}"
-    wrapProgram $out/bin/gscriptor \
-      --set PERL5LIB "${with perlPackages; makePerlPath [ pcscperl GlibObjectIntrospection Glib Gtk3 Pango Cairo CairoGObject ]}"
+    # gscriptor requires perlPackages.GlibObjectIntrospection, which is
+    # currently broken once fixed, it should be wrapped with the following
+    # perl packages:
+    # pcscperl GlibObjectIntrospection Glib Gtk3 Pango Cairo CairoGObject
+    rm $out/bin/gscriptor
     wrapProgram $out/bin/ATR_analysis \
       --set PERL5LIB "${with perlPackages; makePerlPath [ pcscperl ]}"
     wrapProgram $out/bin/pcsc_scan \
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b78a29ed59f3..db91e0a28670 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -8764,6 +8764,7 @@ let
       # see https://github.com/NixOS/nixpkgs/pull/68115
       # and https://github.com/NixOS/nixpkgs/issues/68116
       # adding pkgs.gnome3.gjs does not fix it
+      # once this is fixed, gscriptor in pcsctools should be enabled again
       description = "Dynamically create Perl language bindings";
       license = lib.licenses.lgpl2Plus;
     };
