From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] zsnes: Use `strictDeps`
Date: Fri, 15 Apr 2022 20:55:01 +0000
Message-ID: <168830.patch.02a85b11e969@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/02a85b11e969de4ca597cde8fb35dde4e6a28056
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/zsnes/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/emulators/zsnes/default.nix b/pkgs/applications/emulators/zsnes/default.nix
index c8a9b5a2bee2..56d5bce9fe5c 100644
--- a/pkgs/applications/emulators/zsnes/default.nix
+++ b/pkgs/applications/emulators/zsnes/default.nix
@@ -41,6 +41,11 @@ in stdenv.mkDerivation {
     cd src
   '';
 
+  autoreconfFlags = [
+    "--install" "--force" "--verbose"
+    "-I${lib.getDev SDL}/share/aclocal"
+  ];
+
   preConfigure = ''
     sed -i "/^STRIP/d" configure
     sed -i "/\$STRIP/d" configure
@@ -48,6 +53,8 @@ in stdenv.mkDerivation {
 
   configureFlags = [ "--enable-release" ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   postInstall = ''
