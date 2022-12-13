From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kidletime: Add dependency on wayland-protocols
Date: Tue, 13 Dec 2022 14:55:59 +0000
Message-ID: <205921.patch.79c005677751@nixpkgs.nixlore.dev>
In-Reply-To: <205921@nixpkgs.nixlore.dev>
References: <205921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205921/commits/79c005677751bd9343a32c29b928558eeee31c8d
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kidletime.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kidletime.nix b/pkgs/development/libraries/kde-frameworks/kidletime.nix
index ee6a33a83225..522e3a2a5de3 100644
--- a/pkgs/development/libraries/kde-frameworks/kidletime.nix
+++ b/pkgs/development/libraries/kde-frameworks/kidletime.nix
@@ -2,12 +2,12 @@
   mkDerivation,
   extra-cmake-modules,
   qtbase, qtx11extras,
-  wayland, plasma-wayland-protocols
+  wayland, wayland-protocols, plasma-wayland-protocols
 }:
 
 mkDerivation {
   pname = "kidletime";
   nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ qtx11extras wayland plasma-wayland-protocols ];
+  buildInputs = [ qtx11extras wayland wayland-protocols plasma-wayland-protocols ];
   propagatedBuildInputs = [ qtbase ];
 }
