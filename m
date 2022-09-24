From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.mutter: fixup color-device: Don't create profiles from obvious garbage data
Date: Sat, 24 Sep 2022 21:38:57 +0000
Message-ID: <192831.patch.2015f5a64853@nixpkgs.nixlore.dev>
In-Reply-To: <192831@nixpkgs.nixlore.dev>
References: <192831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192831/commits/2015f5a64853f04ec3081af7d2d09013b48da299
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/mutter/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
index 6e1c254a49b2..13fd975f5fbc 100644
--- a/pkgs/desktops/gnome/core/mutter/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/default.nix
@@ -65,6 +65,27 @@ let self = stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/285a5a4d54ca83b136b787ce5ebf1d774f9499d5.patch";
       sha256 = "/npUE3idMSTVlFptsDpZmGWjZ/d2gqruVlJKq4eF4xU=";
     })
+
+    # color-device: Don't create profiles from obvious garbage data
+    # https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2627
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/d21cab4298116df4c6a8508ce4b1b0fb5ac43b8f.patch";
+      sha256 = "sha256-1tQKCHKEhNz2y8EWY5L1kK0/ELrl99xeaktkjJ3N5sA=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/e986bf52ddaec6f07d21aec0cac3e24ba5dd1f96.patch";
+      sha256 = "sha256-Uh0l1crYo4fOYlVA67Ha0nzvzpPmfowy+mk5xtnNqw0=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/91aac852f677701dead6c3eeb23f1ec6c201973c.patch";
+      sha256 = "sha256-+kMGLeocNJDkaW4dlA7nM6yPuKijOg7xwfs85MtG68I=";
+    })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/a94eb5b60f6577744a67d8b3d0ae7bde801d6957.patch";
+      sha256 = "sha256-+N+yBL3ofgAy8P0UXp9nH6kNKwvV8xlDKKEfqxpI8Ok=";
+    })
+
+
   ];
 
   mesonFlags = [
