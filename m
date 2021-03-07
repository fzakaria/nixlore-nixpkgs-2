From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eog: fix loading libeog
Date: Sun, 07 Mar 2021 19:39:26 +0000
Message-ID: <115353.patch.ce4de941c1f2@nixpkgs.nixlore.dev>
In-Reply-To: <115353@nixpkgs.nixlore.dev>
References: <115353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115353/commits/ce4de941c1f2b72c0a2858143b952ceb7d4b37b1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Visible as an error message in the log.
---
 pkgs/desktops/gnome-3/core/eog/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/gnome-3/core/eog/default.nix b/pkgs/desktops/gnome-3/core/eog/default.nix
index 5187f51cbf2e..5d491942fc02 100644
--- a/pkgs/desktops/gnome-3/core/eog/default.nix
+++ b/pkgs/desktops/gnome-3/core/eog/default.nix
@@ -78,6 +78,10 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  postFixup = ''
+    ln -s $out/lib/eog/libeog${stdenv.targetPlatform.extensions.sharedLibrary} $out/lib/
+  '';
+
   passthru = {
     updateScript = gnome3.updateScript {
       packageName = pname;
