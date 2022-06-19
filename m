From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] appstream: fix cross
Date: Sun, 19 Jun 2022 15:21:29 +0000
Message-ID: <178255.patch.51a9ed44a5fd@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255/commits/51a9ed44a5fdd474f305613cf45526ab88bc5fd0
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/appstream/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index b2b1e40576ea..a24c85ab2092 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -29,6 +29,7 @@
 , pango
 , librsvg
 , systemd
+, appstream
 , nixosTests
 , testers
 , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
@@ -79,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     gperf
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    # TODO(Mindavi): Probably should be done for _all_ cross cases?
+    appstream
     mesonEmulatorHook
   ];
 
