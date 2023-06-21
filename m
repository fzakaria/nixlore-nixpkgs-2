From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spice-vdagent: 0.21.0 -> 0.22.1
Date: Wed, 21 Jun 2023 13:18:15 +0000
Message-ID: <238987.patch.ca0861a1c883@nixpkgs.nixlore.dev>
In-Reply-To: <238987@nixpkgs.nixlore.dev>
References: <238987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238987/commits/ca0861a1c8836176a3d4ba86b1fc9e00453757ea
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/spice-vdagent/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/spice-vdagent/default.nix b/pkgs/applications/virtualization/spice-vdagent/default.nix
index 5390a4fb6625..3911e1882ccb 100644
--- a/pkgs/applications/virtualization/spice-vdagent/default.nix
+++ b/pkgs/applications/virtualization/spice-vdagent/default.nix
@@ -3,15 +3,12 @@
  systemd}:
 stdenv.mkDerivation rec {
   pname = "spice-vdagent";
-  version = "0.21.0";
+  version = "0.22.1";
   src = fetchurl {
     url = "https://www.spice-space.org/download/releases/${pname}-${version}.tar.bz2";
-    sha256 = "0n8jlc1pv6mkry161y656b1nk9hhhminjq6nymzmmyjl7k95ymzx";
+    hash = "sha256-k7DRWspHYsx9N5sXmnEBFJ267WK3IRL/+ys+kLEWh6A=";
   };
 
-  # FIXME: May no longer be needed with spice-vdagent versions over 0.21.0
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
   postPatch = ''
     substituteInPlace data/spice-vdagent.desktop --replace /usr $out
   '';
