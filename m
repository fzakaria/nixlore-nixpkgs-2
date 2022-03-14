From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll: prevent Makefile from seeing /etc/debian_version
Date: Mon, 14 Mar 2022 04:19:28 +0000
Message-ID: <164069.patch.349674544e99@nixpkgs.nixlore.dev>
In-Reply-To: <164069@nixpkgs.nixlore.dev>
References: <164069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164069/commits/349674544e996c33c157ba374d4f59b0a11d68e0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recoll's Makefile assumes the installation should be formatted for
Debian if the file /etc/debian_version exists.  This test will succeed
if nixpkgs is used on Debian without the sandbox (which is not
supported on all architectures).

Let's substituteInPlace the Makfile, replacing a test for the
existence of /etc/debian_version with a call to the "false" binary.
---
 pkgs/applications/search/recoll/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 4c8a4b7850bd..843f214ea1dd 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -55,6 +55,13 @@ mkDerivation rec {
   ] ++ lib.optional withGui qtbase
     ++ lib.optional stdenv.isDarwin libiconv;
 
+  # If /etc/debian_version, recoll passes the unsupported --install-layout=deb option to setup.py
+  # This is only needed when the nix sandbox is not available; if the sandbox is used nix will
+  # prevent the build process from seeing that /etc/debian exists.
+  postPatch = ''
+    substituteInPlace Makefile --replace "shell test -f /etc/debian_version" "shell false"
+  '';
+
   # the filters search through ${PATH} using a sh proc 'checkcmds' for the
   # filtering utils. Short circuit this by replacing the filtering command with
   # the absolute path to the filtering command.
