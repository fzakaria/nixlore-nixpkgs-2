From: "Thomas Torsney-Weir" <torsneyt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] glib is only needed as a buildInput
Date: Mon, 25 Oct 2021 09:59:39 +0000
Message-ID: <142841.patch.57da6767b142@nixpkgs.nixlore.dev>
In-Reply-To: <142841@nixpkgs.nixlore.dev>
References: <142841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142841/commits/57da6767b14298d277d0f7611cf7df0156410b57
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imagej/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
index 8cf4e48e73e1..cd5eea0df2e6 100644
--- a/pkgs/applications/graphics/imagej/default.nix
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -23,7 +23,8 @@ in stdenv.mkDerivation rec {
     url = "https://wsr.imagej.net/distros/cross-platform/ij${version}.zip";
     sha256 = "sha256-MGuUdUDuW3s/yGC68rHr6xxzmYScUjdXRawDpc1UQqw=";
   };
-  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip glib wrapGAppsHook ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip wrapGAppsHook ];
+  buildInputs = [ glib ];
   dontWrapGApps = true;
 
   desktopItems = lib.optionals stdenv.isLinux [
