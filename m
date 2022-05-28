From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-shell: backport fixes for the on-screen keyboard
Date: Sat, 28 May 2022 19:51:28 +0000
Message-ID: <175186.patch.84c496d05e07@nixpkgs.nixlore.dev>
In-Reply-To: <175186@nixpkgs.nixlore.dev>
References: <175186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175186/commits/84c496d05e07fe77dda41920e6bdd16154774fa4
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These backports together fix the issue that the on-screen keyboard
cannot be activated in GNOME 42 and that it has broken rendering when
the screen is rotated. All of them have already been committed to
upstream gnome-shell, so should either land in GNOME 42.2 or at the very
least GNOME 43.
---
 .../desktops/gnome/core/gnome-shell/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix
index e3b8d6c344da..b2ee3b58644c 100644
--- a/pkgs/desktops/gnome/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-shell/default.nix
@@ -104,6 +104,23 @@ stdenv.mkDerivation rec {
       url = "https://src.fedoraproject.org/rpms/gnome-shell/raw/9a647c460b651aaec0b8a21f046cc289c1999416/f/0001-gdm-Work-around-failing-fingerprint-auth.patch";
       sha256 = "pFvZli3TilUt6YwdZztpB8Xq7O60XfuWUuPMMVSpqLw=";
     })
+    # Backport Oo-screen keyboard fixes to GNOME 42
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/a3bfe0ab560ed214c888b79daca89975fed9604e.patch";
+      sha256 = "sha256-JNNiW+bWeUnlwfvcmE4l8O10ZMjv0oWKaJZ/1fTgIgE=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/da3d4e82e359e7aca63652c6d8e4f4ba2c71b722.patch";
+      sha256 = "sha256-WzPJrPFPYf/YTaPviVXfmcz1xvZqUYQegLh4Y4yAo64=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/1fa5c63307e03d806eacdcf14d31e63afc27af20.patch";
+      sha256 = "sha256-2PEkIYkzSahzB31pO1nT/kJNnHKCrtnUSJsw65tWzK0=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/9a0935305d76e7e7c5c9d659b71609d873cfecbb.patch";
+      sha256 = "sha256-zON6P8wYK0wGnb8XXJsEBGs5pTSClNoYBS7wQJM5jzw=";
+    })
   ];
 
   nativeBuildInputs = [
