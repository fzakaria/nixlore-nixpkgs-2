From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] wlr-randr: eliminate unneeded cmake dependency
Date: Tue, 16 Feb 2021 15:38:59 +0000
Message-ID: <113319.patch.90ca606afdb9@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/90ca606afdb94b908230b93d9bf4dd4ac5dbf9e6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wlr-randr/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/wayland/wlr-randr/default.nix b/pkgs/tools/wayland/wlr-randr/default.nix
index 9788878a3d55..e2c941998a99 100644
--- a/pkgs/tools/wayland/wlr-randr/default.nix
+++ b/pkgs/tools/wayland/wlr-randr/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , meson
 , ninja
-, cmake
 , pkg-config
 , wayland
 }:
@@ -19,7 +18,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-JeSxFXSFxcTwJz9EaLb18wtD4ZIT+ATeYM5OyDTJhDQ=";
   };
 
-  nativeBuildInputs = [ meson ninja cmake pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config ];
   buildInputs = [ wayland ];
 
   meta = with lib; {
