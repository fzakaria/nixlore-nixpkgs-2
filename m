From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] cinnamon.cinnamon-settings-daemon: fix csd-backlight-helper build, fixes #101128
Date: Sun, 08 Nov 2020 16:25:31 +0000
Message-ID: <103150.patch.e3ce7e1002de@nixpkgs.nixlore.dev>
In-Reply-To: <103150@nixpkgs.nixlore.dev>
References: <103150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103150/commits/e3ce7e1002de96da39e1d59dda97360f456a56ad
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e0f7d5bcf54e0bd63533a60df11236c836c30f1)
---
 pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
index 418107673a35..4788af897312 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
@@ -28,6 +28,7 @@
 , fontconfig
 , tzdata
 , nss
+, libgudev
 }:
 
 stdenv.mkDerivation rec {
@@ -83,6 +84,7 @@ stdenv.mkDerivation rec {
     xorg.libXfixes
     fontconfig
     nss
+    libgudev
   ];
 
   nativeBuildInputs = [
