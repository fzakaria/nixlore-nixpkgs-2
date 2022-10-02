From: "Dag Harju" <dagharju@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Move build deps to nativeBuildInputs
Date: Sun, 02 Oct 2022 22:56:43 +0000
Message-ID: <194130.patch.84103d1e25bf@nixpkgs.nixlore.dev>
In-Reply-To: <194130@nixpkgs.nixlore.dev>
References: <194130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194130/commits/84103d1e25bf2c9507bb4039820675e0d4cd934f
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/elektroid/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/elektroid/default.nix b/pkgs/applications/misc/elektroid/default.nix
index f7addb7278ab..fa82918e8530 100644
--- a/pkgs/applications/misc/elektroid/default.nix
+++ b/pkgs/applications/misc/elektroid/default.nix
@@ -30,16 +30,19 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-T7jxtmxlFe5WPC2KYDN6jDHwuVkmA6Y/h9qizZFH5rk=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     wrapGAppsHook
     autoreconfHook
-    gtk3
     pkg-config
-    gettext
-    json-glib
     automake
     autoconf
     libtool
+  ];
+
+  buildInputs = [
+    gtk3
+    gettext
+    json-glib
     alsa-lib
     libpulseaudio
     libsndfile
