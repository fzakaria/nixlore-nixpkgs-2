From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] vte-gtk4: Fix copying text
Date: Fri, 10 Feb 2023 20:24:13 +0000
Message-ID: <215722.patch.de22ce4cd5d2@nixpkgs.nixlore.dev>
In-Reply-To: <215722@nixpkgs.nixlore.dev>
References: <215722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215722/commits/de22ce4cd5d2af5bace08fe73636e0aeb4fae125
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9acabf9c601b2178f0d682a3eacc3ff9a4e05560)
---
 pkgs/development/libraries/vte/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index f87557ac4623..8fbec97356f8 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -48,6 +48,13 @@ stdenv.mkDerivation rec {
       url = "https://git.alpinelinux.org/aports/plain/community/vte3/fix-W_EXITCODE.patch?id=4d35c076ce77bfac7655f60c4c3e4c86933ab7dd";
       sha256 = "FkVyhsM0mRUzZmS2Gh172oqwcfXv6PyD6IEgjBhy2uU=";
     })
+
+    # Fix copying text with GTK 4.
+    # https://gitlab.gnome.org/GNOME/vte/-/issues/2584
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/vte/-/commit/ddb2c8ae0baf3b73d77d1f6ce6142e92faa632af.patch";
+      hash = "sha256-5Eu0EH0MBJqJUZ6d5bVe5+hl4Z/Gd3Yltz0VAQK7ogY=";
+    })
   ];
 
   nativeBuildInputs = [
