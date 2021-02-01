From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdk-pixbuf: add patch for CVE-2020-29385
Date: Mon, 01 Feb 2021 10:56:08 +0000
Message-ID: <111542.patch.a80b6ca83fff@nixpkgs.nixlore.dev>
In-Reply-To: <111542@nixpkgs.nixlore.dev>
References: <111542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111542/commits/a80b6ca83fffaf2ff5eff32a4460541dd523a7dd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdk-pixbuf/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index 08b8f70b2d9a..ff2bae13f563 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -44,6 +44,12 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/gdk-pixbuf/merge_requests/59.diff";
       sha256 = "0kaflac3mrh6031hwxk7j9fhli775hc503818h8zfl6b28zyn93f";
     })
+
+    (fetchpatch {
+      name = "CVE-2020-29385.patch";
+      url = "https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/commit/bdd3acbd48a575d418ba6bf1b32d7bda2fae1c81.patch";
+      sha256 = "0cbf9sigdk49323wdhi46lxap8agjl72wjscvsg5mxq1dfc9f98k";
+    })
   ];
 
   nativeBuildInputs = [
