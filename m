From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemd: remove patchelf, coreutils from nativeBuildInputs as it is part of the stdenv
Date: Sun, 25 Jul 2021 14:02:57 +0000
Message-ID: <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
In-Reply-To: <131482@nixpkgs.nixlore.dev>
References: <131482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131482/commits/b6ac1dedf50af4cc70b9c0ce7e774fe20896c1f0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 45786151aa8b..fc4c6c872b49 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -12,7 +12,6 @@
 , coreutils
 , gperf
 , getent
-, patchelf
 , glibcLocales
 , glib
 , substituteAll
@@ -271,9 +270,7 @@ stdenv.mkDerivation rec {
     gperf
     ninja
     meson
-    coreutils # meson calls date, stat etc.
     glibcLocales
-    patchelf
     getent
     m4
 
