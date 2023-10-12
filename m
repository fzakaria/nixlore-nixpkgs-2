From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.gnome-shell: Backport fixes to shortcut handling
Date: Thu, 12 Oct 2023 13:59:07 +0000
Message-ID: <260695.patch.ae61045dd25d@nixpkgs.nixlore.dev>
In-Reply-To: <260695@nixpkgs.nixlore.dev>
References: <260695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260695/commits/ae61045dd25dd66ca0ba52306b2da42c88d8c15d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-43090.
---
 pkgs/desktops/gnome/core/gnome-shell/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix
index 4c069c20ab11..f6bcd86827d3 100644
--- a/pkgs/desktops/gnome/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-shell/default.nix
@@ -106,6 +106,17 @@ stdenv.mkDerivation rec {
       url = "https://src.fedoraproject.org/rpms/gnome-shell/raw/9a647c460b651aaec0b8a21f046cc289c1999416/f/0001-gdm-Work-around-failing-fingerprint-auth.patch";
       sha256 = "pFvZli3TilUt6YwdZztpB8Xq7O60XfuWUuPMMVSpqLw=";
     })
+
+    # screenshot: Some fixes to shortcut handling
+    # https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/2944
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/39b0c0030b0f86727da06d55f23e04a1b313797c.patch";
+      sha256 = "Z9s1zxiZoApYCOO2OhVB5tvnkbOShCNy4PuWf/U8ryU=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/23e24a4eba4679167746e613240ba9813a689dbb.patch";
+      sha256 = "OBuP6fDGDgaRx/YpBQaZ/RWc9i5XAkqBdSnBeVAxWow=";
+    })
   ];
 
   nativeBuildInputs = [
