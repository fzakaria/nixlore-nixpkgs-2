From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wayland-protocols: disable fortify hardening, when tests are enabled
Date: Mon, 11 Jul 2022 16:18:39 +0000
Message-ID: <181132.patch.eb39320957b5@nixpkgs.nixlore.dev>
In-Reply-To: <181132@nixpkgs.nixlore.dev>
References: <181132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181132/commits/eb39320957b5f2e18cdb9cc9abca922cb1037480
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayland/protocols.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
index 9857217b8e77..995192d769b5 100644
--- a/pkgs/development/libraries/wayland/protocols.nix
+++ b/pkgs/development/libraries/wayland/protocols.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [ "-Dtests=${lib.boolToString doCheck}" ];
 
+  hardeningDisable = lib.optional doCheck "fortify";
+
   meta = {
     description = "Wayland protocol extensions";
     longDescription = ''
