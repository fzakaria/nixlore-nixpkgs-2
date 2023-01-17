From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libconfuse: disable enableParallelBuilding
Date: Tue, 17 Jan 2023 08:35:56 +0000
Message-ID: <211201.patch.c0e263d8e00d@nixpkgs.nixlore.dev>
In-Reply-To: <211201@nixpkgs.nixlore.dev>
References: <211201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211201/commits/c0e263d8e00d139d3708c02cfe7854fc69753fe1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libconfuse/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libconfuse/default.nix b/pkgs/development/libraries/libconfuse/default.nix
index 91a5a2f26f87..d97b6f96f068 100644
--- a/pkgs/development/libraries/libconfuse/default.nix
+++ b/pkgs/development/libraries/libconfuse/default.nix
@@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook flex ];
 
-  enableParallelBuilding = true;
+  # occasional failures involving `lexer.o`
+  #enableParallelBuilding = true;
 
   # On darwin the tests depend on the installed libraries because of install_name.
   doInstallCheck = true;
