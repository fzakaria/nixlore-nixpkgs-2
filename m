From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revert use of -Dauto_features, as requested by @jtojnar
Date: Sat, 19 Feb 2022 22:51:42 +0000
Message-ID: <160967.patch.0f5ac13a3c0b@nixpkgs.nixlore.dev>
In-Reply-To: <160967@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967/commits/0f5ac13a3c0b79c5be1ae3c870298c980c4ed97e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/160967#issuecomment-1081678686
---
 pkgs/applications/misc/seatd/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
index ffe63e439eab..177476900aa9 100644
--- a/pkgs/applications/misc/seatd/default.nix
+++ b/pkgs/applications/misc/seatd/default.nix
@@ -27,7 +27,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals systemdSupport [ systemd ];
 
-  mesonFlags = [ "-Dauto_features=auto" "-Dlibseat-builtin=enabled" ];
+  mesonFlags = [
+    "-Dlibseat-logind=${if systemdSupport then "systemd" else "disabled"}"
+    "-Dlibseat-builtin=enabled"
+    "-Dserver=enabled"
+  ];
 
   meta = with lib; {
     description = "A universal seat management library";
