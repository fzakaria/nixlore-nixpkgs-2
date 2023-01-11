From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: fix the libexecdir in the pkg-config config file
Date: Wed, 11 Jan 2023 00:26:40 +0000
Message-ID: <210134.patch.4fc551f4ddf0@nixpkgs.nixlore.dev>
In-Reply-To: <210134@nixpkgs.nixlore.dev>
References: <210134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210134/commits/4fc551f4ddf0df178c34d6084afbfd118aa50168
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few lines above this change, libexec is explicitly moved to the dev
output. Therefore the pkg-config should point to it too.
---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 5bbed5cb51e5..4f1825e441a4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -270,7 +270,8 @@ stdenv.mkDerivation rec {
 
     # fixup .pc file (where to find 'moc' etc.)
     sed -i "$dev/lib/pkgconfig/Qt6Core.pc" \
-      -e "/^bindir=/ c bindir=$dev/bin"
+      -e "/^bindir=/ c bindir=$dev/bin" \
+      -e "/^libexecdir=/ c libexecdir=$dev/libexec"
 
     patchShebangs $out $dev
   '';
