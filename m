From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] cups-kyocera (cups driver): call {pre,post}Install
Date: Wed, 11 Aug 2021 19:16:37 +0000
Message-ID: <133537.patch.2c28e0dc1811@nixpkgs.nixlore.dev>
In-Reply-To: <133537@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537/commits/2c28e0dc18110736437e2a0b760aa933dd475ee0
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `preInstall` and `postInstall` to the `installPhase` to
permit package overrides to add commands to the install phase.

Suggested by r-rmcgibbo bot in
https://github.com/NixOS/nixpkgs/pull/133537#issuecomment-897437621
---
 pkgs/misc/cups/drivers/kyocera/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/cups/drivers/kyocera/default.nix b/pkgs/misc/cups/drivers/kyocera/default.nix
index 12e6f5bb4bae..0a560e3188f6 100644
--- a/pkgs/misc/cups/drivers/kyocera/default.nix
+++ b/pkgs/misc/cups/drivers/kyocera/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ patchPpdFilesHook ];
 
   installPhase = ''
+    runHook preInstall
+
     tar -xvf ${platform}/Global/English.tar.gz
     install -Dm755 English/rastertokpsl $out/lib/cups/filter/rastertokpsl
     patchelf \
@@ -41,6 +43,8 @@ stdenv.mkDerivation {
     mkdir -p $out/share/cups/model/Kyocera
     cd English
     cp *.ppd $out/share/cups/model/Kyocera
+
+    runHook postInstall
   '';
 
   ppdFileCommands = [ "rastertokpsl" ];
