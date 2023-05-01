From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] heroic: add patch for upstream bugfix
Date: Mon, 01 May 2023 20:03:37 +0000
Message-ID: <229355.patch.f89d168e5749@nixpkgs.nixlore.dev>
In-Reply-To: <229355@nixpkgs.nixlore.dev>
References: <229355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229355/commits/f89d168e57499356c792b480d522c1886f52a899
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.7.1 introduced a bug that caused the application to capture common
keyboard shortcuts regardless of focus.  There has been fixed upstream
but not yet made it into a release.
---
 pkgs/games/heroic/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
index 8e668be5aa0b..22913264f3c7 100644
--- a/pkgs/games/heroic/default.nix
+++ b/pkgs/games/heroic/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchYarnDeps
+, fetchpatch
 , gitUpdater
 , yarn
 , fixup_yarn_lock
@@ -30,6 +31,15 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-R0lZrVfUH8NucuwarcE47jQ8ex5FY2hK6jJJ2TIRSWY=";
   };
 
+  patches = [
+    # Fix for capturing keyboard shortcuts when not in focus.
+    # TODO: Remove when updating past 2.7.1.
+    (fetchpatch {
+      url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/commit/c82e6ca8dd7070071793fe5a3c4c04b4ae02c3c7.patch";
+      hash = "sha256-Pum67YPejfq8ERv6XWVLQzs+/SyNojmTGTQpE0UR4kg=";
+    })
+  ];
+
   nativeBuildInputs = [
     yarn
     fixup_yarn_lock
