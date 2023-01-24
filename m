From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volume_key: fix cross
Date: Tue, 24 Jan 2023 22:46:46 +0000
Message-ID: <212501.patch.10a9cce76904@nixpkgs.nixlore.dev>
In-Reply-To: <212501@nixpkgs.nixlore.dev>
References: <212501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212501/commits/10a9cce76904ae5c68de574ce9265804c6f27f66
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpgme comes with autoconf macros, so needs to be in nativeBuildInputs.

I've removed some redundant inputs as well: we don't need autoconf,
automake and libtool since we have autoreconfHook, and we don't need
gpgme in buildInputs since with --with-gpgme-prefix configure flag
does the same thing.

Set strictDeps to catch regressions.
---
 pkgs/development/libraries/volume-key/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/volume-key/default.nix b/pkgs/development/libraries/volume-key/default.nix
index cc0049ef756c..2c2774521762 100644
--- a/pkgs/development/libraries/volume-key/default.nix
+++ b/pkgs/development/libraries/volume-key/default.nix
@@ -16,9 +16,11 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" "dev" "py" ];
 
-  nativeBuildInputs = [ autoconf automake libtool pkg-config gettext swig autoreconfHook ];
+  strictDeps = true;
 
-  buildInputs = [ glib cryptsetup nss util-linux gpgme ncurses ];
+  nativeBuildInputs = [ autoreconfHook gettext gpgme pkg-config swig ];
+
+  buildInputs = [ glib cryptsetup nss util-linux ncurses ];
 
   configureFlags = [
     "--with-gpgme-prefix=${gpgme.dev}"
