From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vte: fix darwin build
Date: Mon, 27 Dec 2021 15:58:20 +0000
Message-ID: <152350.patch.ec8db285ff20@nixpkgs.nixlore.dev>
In-Reply-To: <152350@nixpkgs.nixlore.dev>
References: <152350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152350/commits/ec8db285ff20e96aab6539b551a853caa9531241
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vte/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 9e9442082901..0267cdb50e66 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation rec {
       url = "https://git.alpinelinux.org/aports/plain/community/vte3/fix-W_EXITCODE.patch?id=4d35c076ce77bfac7655f60c4c3e4c86933ab7dd";
       sha256 = "FkVyhsM0mRUzZmS2Gh172oqwcfXv6PyD6IEgjBhy2uU=";
     })
+  ] ++ lib.optionals stdenv.isDarwin [
+    # https://gitlab.gnome.org/GNOME/vte/-/issues/2544
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/vte/-/commit/22c815f3556450b37596bad48f03aef48d397f45.patch";
+      sha256 = "sha256-hS6KN0YYvS6TszGn/oabmbaufecl4lnm0c6cXj7kWOg=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -78,6 +84,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = lib.optionals (!systemdSupport) [
     "-D_systemd=false"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-D_b_symbolic_functions=false"
   ];
 
   postPatch = ''
