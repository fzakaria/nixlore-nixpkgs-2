From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] qalculate-gtk: fix parallel build
Date: Mon, 24 Aug 2020 05:26:01 +0000
Message-ID: <96141.patch.a3ce3f59319c@nixpkgs.nixlore.dev>
In-Reply-To: <96141@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141/commits/a3ce3f59319c35f13cb966547bd76b3fa85e0014
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/qalculate-gtk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/math/qalculate-gtk/default.nix b/pkgs/applications/science/math/qalculate-gtk/default.nix
index c3976d5601ae..d1ab05d4cde8 100644
--- a/pkgs/applications/science/math/qalculate-gtk/default.nix
+++ b/pkgs/applications/science/math/qalculate-gtk/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     # https://github.com/Qalculate/qalculate-gtk/pull/178
     substituteInPlace configure.ac --replace 'libxml-2.0' 'libxml-2.0 gio-unix-2.0'
+
+    # https://github.com/Qalculate/qalculate-gtk/pull/179
+    echo searchprovider.o: gnome-search-provider2.c >>src/Makefile.am
   '';
 
   hardeningDisable = [ "format" ];
