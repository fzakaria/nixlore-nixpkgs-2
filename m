From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kody: apply patch for CVE-2023-23082
Date: Wed, 08 Mar 2023 21:58:28 +0000
Message-ID: <220223.patch.e3d340645909@nixpkgs.nixlore.dev>
In-Reply-To: <220223@nixpkgs.nixlore.dev>
References: <220223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220223/commits/e3d340645909af5c5a535f91861acbbb65977a1b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/unwrapped.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 144c87de3ec4..3053385905c5 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, autoconf, automake, libtool, makeWrapper
+{ stdenv, lib, fetchFromGitHub, fetchpatch, autoconf, automake, libtool, makeWrapper
 , pkg-config, cmake, yasm, python3Packages
 , libxcrypt, libgcrypt, libgpg-error, libunistring
 , boost, avahi, lame
@@ -114,6 +114,11 @@ in stdenv.mkDerivation {
     # to it.
     patches = [
       ./add-KODI_WEBSERVER_EXTRA_WHITELIST.patch
+      (fetchpatch {
+        url = "https://github.com/xbmc/xbmc/commit/8c2aafb6d4987833803e037c923aaf83f9ff41e1.patch";
+        name = "CVE-2023-23082.patch";
+        sha256 = "sha256-px2eWzH8N3LVCQ3CpK5mQ3eDJQ3SEHZbgN4WPmxFODw=";
+      })
     ];
 
     buildInputs = [
