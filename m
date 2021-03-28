From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] carla: Fix NSM compatibility
Date: Sun, 28 Mar 2021 12:19:11 +0000
Message-ID: <117880.patch.87d158a62dc0@nixpkgs.nixlore.dev>
In-Reply-To: <117880@nixpkgs.nixlore.dev>
References: <117880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117880/commits/87d158a62dc042ce9948f6dea607d224f1e7d05f
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This closes #117781 by patching the result wrapPythonScript.
It makes NSM support in carla work but might resolve even other
issues related to the double wrapping and appname missmatches
---
 pkgs/applications/audio/carla/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 40fb0cfda596..4b2ad33998ba 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -67,6 +67,11 @@ stdenv.mkDerivation rec {
         --prefix PATH : "$program_PATH:${which}/bin" \
         --set PYTHONNOUSERSITE true
     done
+
+    # Hardcode --with-appname argument to `carla` since python wrapper is being wrapped again by QT wrapper.
+    # This resolves issues with NSM
+    # see https://github.com/jackaudio/new-session-manager/issues/73
+    sed -i 's/--with-appname="$0"/--with-appname="carla"/g' $out/bin/.carla-wrapped
   '';
 
   meta = with lib; {
