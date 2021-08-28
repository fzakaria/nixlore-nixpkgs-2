From: "Jared Beller" <jbellerb@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libressl: fix pkg-config exec_prefix Patches the CMake configuration so exec_prefix points to the -bin output instead of the main -lib output.
Date: Sat, 28 Aug 2021 03:52:28 +0000
Message-ID: <136002.patch.b5cd217d7d64@nixpkgs.nixlore.dev>
In-Reply-To: <136002@nixpkgs.nixlore.dev>
References: <136002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136002/commits/b5cd217d7d643c38f42040207e1d1353cc48b37f
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index fb362ebbad2f..189339876682 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -32,6 +32,9 @@ let
     # removing ./configure pre-config.
     preConfigure = ''
       rm configure
+      substituteInPlace CMakeLists.txt \
+        --replace 'exec_prefix \''${prefix}' "exec_prefix ${placeholder "bin"}" \
+        --replace 'libdir      \''${exec_prefix}' 'libdir \''${prefix}'
     '';
 
     inherit patches;
