From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] looking-glass-client: allow terminal to be disabled
Date: Wed, 09 Feb 2022 21:22:00 +0000
Message-ID: <158819.patch.0f0d3556d12d@nixpkgs.nixlore.dev>
In-Reply-To: <158819@nixpkgs.nixlore.dev>
References: <158819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158819/commits/0f0d3556d12d2365ebcc12c98dc4f84454158371
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/looking-glass-client/default.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 5d2be06db0a3..36717f952159 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -2,6 +2,7 @@
 , freefont_ttf, spice-protocol, nettle, libbfd, fontconfig, libffi, expat
 , libxkbcommon, libGL, libXext, libXrandr, libXi, libXScrnSaver, libXinerama
 , libXcursor, libXpresent, wayland, wayland-protocols
+, terminal ? true
 }:
 
 let
@@ -11,7 +12,7 @@ let
     type = "Application";
     exec = "looking-glass-client";
     icon = "lg-logo";
-    terminal = true;
+    inherit terminal;
   };
 in
 stdenv.mkDerivation rec {
