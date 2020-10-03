From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] gtk-doc: 1.32 -> 1.32.1
Date: Sat, 03 Oct 2020 18:17:43 +0000
Message-ID: <99498.patch.013d227bbfb5@nixpkgs.nixlore.dev>
In-Reply-To: <99498@nixpkgs.nixlore.dev>
References: <99498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99498/commits/013d227bbfb5fc042d5f099463c1c8ac2fbb964c
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an official release yet, but this is needed for gnome 3.38.
---
 pkgs/development/tools/documentation/gtk-doc/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
index c93ee954ceab..9379dbce08cc 100644
--- a/pkgs/development/tools/documentation/gtk-doc/default.nix
+++ b/pkgs/development/tools/documentation/gtk-doc/default.nix
@@ -14,16 +14,18 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gtk-doc";
-  version = "1.32";
+  version = "1.32.1";
 
+  # TODO: Is this used?
   format = "other";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = pname;
-    rev = "GTK_DOC_${stdenv.lib.replaceStrings ["."] ["_"] version }";
-    sha256 = "14fihxj662gg4ln1ngff6s52zzkpbcc58qa0nxysxypnhp0h4ypk";
+    # 1.32.1 is needed for glib, see https://gitlab.gnome.org/GNOME/gtk-doc/-/issues/128
+    rev = "b2092227f5b6718c27380d6a7bd6842ffa008d56";
+    sha256 = "0jqkyj96dm4c45j4axs4196qiqsphbg362n4fywh56hsmr3cx7bj";
   };
 
   patches = [
