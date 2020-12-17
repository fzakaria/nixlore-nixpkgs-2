From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] kdecoration: broken with Qt < 5.15
Date: Thu, 17 Dec 2020 06:47:39 +0000
Message-ID: <107086.patch.4358ab6eac48@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086/commits/4358ab6eac48fc4b322f662b95fffc222df19268
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kdecoration.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/kdecoration.nix b/pkgs/desktops/plasma-5/kdecoration.nix
index 569da3c70349..9a09ce30f4c9 100644
--- a/pkgs/desktops/plasma-5/kdecoration.nix
+++ b/pkgs/desktops/plasma-5/kdecoration.nix
@@ -1,8 +1,9 @@
-{ mkDerivation, extra-cmake-modules, qtbase, ki18n }:
+{ mkDerivation, lib, extra-cmake-modules, qtbase, ki18n }:
 
 mkDerivation {
   name = "kdecoration";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [ qtbase ki18n ];
   outputs = [ "out" "dev" ];
+  meta.broken = lib.versionOlder qtbase.version "5.15.0";
 }
