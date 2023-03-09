From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/libraries/qt-5/modules/qtwebengine.nix
Date: Thu, 09 Mar 2023 10:04:19 +0000
Message-ID: <220319.patch.d6564c0144cd@nixpkgs.nixlore.dev>
In-Reply-To: <220319@nixpkgs.nixlore.dev>
References: <220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220319/commits/d6564c0144cd410333705050c9695917c837014d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 8bea2eb38ef9..867679ff8650 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -37,7 +37,8 @@ let
   # insists that it is named `pkg-config` with no target prefix.
   # So we re-wrap the host platform's pkg-config.
   pkg-config-wrapped-without-prefix = stdenv.mkDerivation {
-    name = "pkg-config-wrapper-without-target-prefix";
+    pname = "pkg-config-wrapper-without-target-prefix";
+    inherit (buildPackages.pkg-config) version;
     dontUnpack = true;
     dontBuild = true;
     installPhase = ''
