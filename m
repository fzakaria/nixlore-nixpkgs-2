From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-shell: backport unlock osk fix
Date: Wed, 20 Apr 2022 11:26:01 +0000
Message-ID: <169429.patch.53cda2c8da57@nixpkgs.nixlore.dev>
In-Reply-To: <169429@nixpkgs.nixlore.dev>
References: <169429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169429/commits/53cda2c8da57adb8430d59eef911b34593ba504d
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of
https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/2263
---
 pkgs/desktops/gnome/core/gnome-shell/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix
index 3b89ceb78172..1bc55e4d60fe 100644
--- a/pkgs/desktops/gnome/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-shell/default.nix
@@ -98,6 +98,17 @@ stdenv.mkDerivation rec {
       sha256 = "14h7ahlxgly0n3sskzq9dhxzbyb04fn80pv74vz1526396676dzl";
     })
 
+    # Fix OSK being non-functional in modals and unlock dialog
+    # https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/5317
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/dd569f17e3c8675f9e89f8d1f0e530c574855d81.patch";
+      sha256 = "sha256-ykzX6aoVxCTMnJH6IN2mQfcu8qAh6upFSqQBC02ra1s=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/34ed5e61c6070b2b9475e2008869f12f45f183f4.patch";
+      sha256 = "sha256-ykzX6aoVxCTMnJH6IN2mQfcu8qAh6upFSqQBC02ra1s=";
+    })
+
     # Work around failing fingerprint auth
     (fetchpatch {
       url = "https://src.fedoraproject.org/rpms/gnome-shell/raw/9a647c460b651aaec0b8a21f046cc289c1999416/f/0001-gdm-Work-around-failing-fingerprint-auth.patch";
