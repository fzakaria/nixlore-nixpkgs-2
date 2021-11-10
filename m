From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] tokyo-tyrant: format, remove arbitrary choice
Date: Wed, 10 Nov 2021 20:01:01 +0000
Message-ID: <145411.patch.284681784712@nixpkgs.nixlore.dev>
In-Reply-To: <145411@nixpkgs.nixlore.dev>
References: <145411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145411/commits/284681784712e73991c8c5d1f3643d61fcc261e9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/tokyo-tyrant/default.nix        | 42 +++++++++----------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/libraries/tokyo-tyrant/default.nix b/pkgs/development/libraries/tokyo-tyrant/default.nix
index 6431e6a1a7a5..879666f2490a 100644
--- a/pkgs/development/libraries/tokyo-tyrant/default.nix
+++ b/pkgs/development/libraries/tokyo-tyrant/default.nix
@@ -11,31 +11,27 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ tokyocabinet ];
 
-  doCheck = false;                                # FIXME
+  doCheck = false; # FIXME
 
-  meta = {
+  meta = with lib; {
     description = "Network interface of the Tokyo Cabinet DBM";
-
-    longDescription =
-      '' Tokyo Tyrant is a package of network interface to the DBM called
-         Tokyo Cabinet.  Though the DBM has high performance, you might
-         bother in case that multiple processes share the same database, or
-         remote processes access the database.  Thus, Tokyo Tyrant is
-         provided for concurrent and remote connections to Tokyo Cabinet.  It
-         is composed of the server process managing a database and its access
-         library for client applications.
-
-         Tokyo Tyrant is written in the C language, and provided as API of C,
-         Perl, and Ruby.  Tokyo Tyrant is available on platforms which have
-         API conforming to C99 and POSIX.  Tokyo Tyrant is a free software
-         licensed under the GNU Lesser General Public License.
-       '';
-
+    longDescription = ''
+      Tokyo Tyrant is a package of network interface to the DBM called
+      Tokyo Cabinet.  Though the DBM has high performance, you might
+      bother in case that multiple processes share the same database, or
+      remote processes access the database.  Thus, Tokyo Tyrant is
+      provided for concurrent and remote connections to Tokyo Cabinet.  It
+      is composed of the server process managing a database and its access
+      library for client applications.
+
+      Tokyo Tyrant is written in the C language, and provided as API of C,
+      Perl, and Ruby.  Tokyo Tyrant is available on platforms which have
+      API conforming to C99 and POSIX.  Tokyo Tyrant is a free software
+      licensed under the GNU Lesser General Public License.
+    '';
     homepage = "https://fallabs.com/tokyotyrant/";
-
-    license = lib.licenses.lgpl21Plus;
-
-    platforms = lib.platforms.gnu ++ lib.platforms.linux;         # arbitrary choice
-    maintainers = [ ];
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
   };
 }
