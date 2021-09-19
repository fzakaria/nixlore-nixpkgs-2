From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: remove build references from cross compiles
Date: Sun, 19 Sep 2021 21:40:03 +0000
Message-ID: <138580.patch.3f544ff584c4@nixpkgs.nixlore.dev>
In-Reply-To: <138580@nixpkgs.nixlore.dev>
References: <138580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138580/commits/3f544ff584c4a34e626d31b1a1c4005e293704b6
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can pull in host python and bash.
---
 pkgs/development/libraries/glib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 3c8fe4d569fa..931800593e18 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -158,6 +158,9 @@ stdenv.mkDerivation rec {
       -i "$dev"/include/glib-2.0/gobject/gobjectnotifyqueue.c
   '' + optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     cp -r ${buildPackages.glib.devdoc} $devdoc
+
+    # Remove references to build dependencies from closure
+    rm $dev/bin/*
   '';
 
   checkInputs = [ tzdata desktop-file-utils shared-mime-info ];
