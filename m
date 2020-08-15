From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/75] ffmpeg: set explicit --enable-libass
Date: Sat, 15 Aug 2020 07:18:50 +0000
Message-ID: <95492.patch.1b54b2aa0d67@nixpkgs.nixlore.dev>
In-Reply-To: <95492@nixpkgs.nixlore.dev>
References: <95492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95492/commits/1b54b2aa0d670ac98c3d5529a19f67bd2a219e1e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for subtitles filter.
---
 pkgs/development/libraries/ffmpeg/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 5b98884c1fc5..d763fb513545 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -126,6 +126,7 @@ stdenv.mkDerivation rec {
     # Docs
       (ifMinVer "0.6" "--disable-doc")
     # External Libraries
+      "--enable-libass"
       "--enable-bzlib"
       "--enable-gnutls"
       (ifMinVer "1.0" "--enable-fontconfig")
