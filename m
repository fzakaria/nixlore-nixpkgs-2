From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Coding style as requested by https://github.com/NixOS/nixpkgs/pull/163859#pullrequestreview-908028427
Date: Sat, 12 Mar 2022 15:35:42 +0000
Message-ID: <163859.patch.3e5b321be75a@nixpkgs.nixlore.dev>
In-Reply-To: <163859@nixpkgs.nixlore.dev>
References: <163859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163859/commits/3e5b321be75ae9d619235c124083270cd4dbe214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vte/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
index 13fa5cdfe1f8..739808dda98d 100644
--- a/pkgs/development/libraries/vte/default.nix
+++ b/pkgs/development/libraries/vte/default.nix
@@ -46,8 +46,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  mesonFlags = lib.optionals (!systemdSupport) [ "-D_systemd=false" ];
-
   nativeBuildInputs = [
     gettext
     gobject-introspection
@@ -70,6 +68,10 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
+  mesonFlags = lib.optionals (!systemdSupport) [
+    "-D_systemd=false"
+  ];
+
   propagatedBuildInputs = [
     # Required by vte-2.91.pc.
     gtk3
