From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bambootracker: mark broken on darwin
Date: Wed, 17 Feb 2021 17:01:20 +0000
Message-ID: <113415.patch.bfb8c5e94471@nixpkgs.nixlore.dev>
In-Reply-To: <113415@nixpkgs.nixlore.dev>
References: <113415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113415/commits/bfb8c5e94471bfd3aba294b8115072f85a53c8b2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80e8b033874b60e28d714733a39e5c84495b4204)
---
 pkgs/applications/audio/bambootracker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
index 18a98eaaeb64..fc7d05e12237 100644
--- a/pkgs/applications/audio/bambootracker/default.nix
+++ b/pkgs/applications/audio/bambootracker/default.nix
@@ -1,6 +1,7 @@
 { mkDerivation
 , stdenv
 , lib
+, stdenv
 , fetchFromGitHub
 , qmake
 , pkg-config
@@ -57,5 +58,6 @@ mkDerivation rec {
     license = licenses.gpl2Only;
     platforms = platforms.all;
     maintainers = with maintainers; [ OPNA2608 ];
+    broken = stdenv.isDarwin;
   };
 }
