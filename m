From: "hw-lunemann" <hw.lunemann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add elfutils to fhsenv Pressure-vessel's helper *-inspect-library now depends on libelf.so.1 which is provided by elfutils.out (not libelf) on nixos.
Date: Fri, 17 Feb 2023 23:27:49 +0000
Message-ID: <216883.patch.eaf87014062f@nixpkgs.nixlore.dev>
In-Reply-To: <216883@nixpkgs.nixlore.dev>
References: <216883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216883/commits/eaf87014062fc1fc8fdfeb19dd81b208f41d46f9
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/fhsenv.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 614d9823f9ff..7d496a5ec969 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -145,6 +145,9 @@ in buildFHSUserEnv rec {
     xorg.libXxf86vm
     libelf
 
+    # pressure-vessel (required for mangohud and possibly more)
+    elfutils.out
+
     # Required
     glib
     gtk2
