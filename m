From: "Ari Becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-studio: add e2fsprogs dependency
Date: Tue, 03 May 2022 06:25:03 +0000
Message-ID: <171356.patch.ec9f5dfd31c1@nixpkgs.nixlore.dev>
In-Reply-To: <171356@nixpkgs.nixlore.dev>
References: <171356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171356/commits/ec9f5dfd31c1e42a9af1dabeedf0eccd9876e1b1
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #171355
---
 pkgs/applications/editors/android-studio/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index ac293faee3b5..2b469eafa767 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -6,6 +6,7 @@
 , cacert
 , coreutils
 , dbus
+, e2fsprogs
 , expat
 , fetchurl
 , findutils
@@ -114,6 +115,9 @@ let
           libXi
           libXrender
           libXtst
+          
+          # No crash, but attempted to load at startup
+          e2fsprogs
 
           # Gradle wants libstdc++.so.6
           stdenv.cc.cc.lib
