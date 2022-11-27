From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] glib: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:23:59 +0000
Message-ID: <203342.patch.e4316c393195@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/e4316c3931959fbd75f0ec0f7d9132fed943e86c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index a566062c0ee4..8baac32a41a4 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -11,7 +11,7 @@
 , python3
 , libiconv, zlib, libffi, pcre2, libelf, gnome, libselinux, bash, gnum4, gtk-doc, docbook_xsl, docbook_xml_dtd_45, libxslt
 # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
-, util-linuxMinimal ? null
+, util-linuxMinimal
 , buildPackages
 
 # this is just for tests (not in the closure of any regular package)
@@ -22,8 +22,6 @@
 , runCommand, git, coccinelle
 }:
 
-assert stdenv.isLinux -> util-linuxMinimal != null;
-
 # TODO:
 # * Make it build without python
 #     Problem: an example (test?) program needs it.
