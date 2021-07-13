From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] polybar: use config.pulseaudio to activate pulseaudio
Date: Tue, 13 Jul 2021 19:16:54 +0000
Message-ID: <130124.patch.2913fceb38ac@nixpkgs.nixlore.dev>
In-Reply-To: <130124@nixpkgs.nixlore.dev>
References: <130124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130124/commits/2913fceb38aca4ee8537a086f47d711f4a0b4d0b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polybar/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
index 099813483a4a..4fe2480810b3 100644
--- a/pkgs/applications/misc/polybar/default.nix
+++ b/pkgs/applications/misc/polybar/default.nix
@@ -1,4 +1,5 @@
-{ cairo
+{ config
+, cairo
 , cmake
 , fetchFromGitHub
 , libXdmcp
@@ -33,7 +34,7 @@
 , alsaSupport   ? true
 , githubSupport ? false
 , mpdSupport    ? false
-, pulseSupport  ? false
+, pulseSupport  ? config.pulseaudio or false
 , iwSupport     ? false
 , nlSupport     ? true
 , i3Support     ? false
