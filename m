From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teamspeak_server: add missing runHook commands
Date: Mon, 31 May 2021 00:59:51 +0000
Message-ID: <125013.patch.0699e902e6fe@nixpkgs.nixlore.dev>
In-Reply-To: <125013@nixpkgs.nixlore.dev>
References: <125013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125013/commits/0699e902e6fef1b9d51f523657575430c8a41354
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88b0d669e470b35399c1c0d226f8c42ff6aab55b)
---
 .../networking/instant-messengers/teamspeak/server.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
index d76be9c81ca4..daa97b682176 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
@@ -18,6 +18,8 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoPatchelfHook ];
 
   installPhase = ''
+    runHook preInstall
+
     # Install files.
     mkdir -p $out/lib/teamspeak
     mv * $out/lib/teamspeak/
@@ -26,6 +28,8 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/bin/
     ln -s $out/lib/teamspeak/ts3server $out/bin/ts3server
     ln -s $out/lib/teamspeak/tsdns/tsdnsserver $out/bin/tsdnsserver
+
+    runHook postInstall
   '';
 
   passthru.updateScript = writeScript "update-teampeak-server" ''
