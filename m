From: "Omoroca13" <54456290+Omoroca13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch/cores: unmark broken
Date: Fri, 30 Oct 2020 10:11:51 +0000
Message-ID: <102145.patch.3c55b2339a3e@nixpkgs.nixlore.dev>
In-Reply-To: <102145@nixpkgs.nixlore.dev>
References: <102145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102145/commits/3c55b2339a3ef2f3444ecb809bb3d0c44a290048
X-GitHub-Login: Omoroca13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index ef7f483fef2c..2a6fd6cee7ea 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -49,7 +49,7 @@ let
     };
 
     meta = with stdenv.lib; {
-      broken = true;
+      broken = a.broken or false;
       inherit (a) description license;
       homepage = "https://www.libretro.com/";
       maintainers = with maintainers; [ edwtjo hrdinka MP2E ];
@@ -630,6 +630,7 @@ in with stdenv.lib.licenses;
       rev = "02987af9b81a9c3294af8fb9d5a34f9826a2cf4d";
       sha256 = "0gl7irmn5d8lk7kf484vgw6kb325fq4ghwsni3il4nm5n2a8yglh";
     };
+    broken = true;
     description = "Port of MAME ~2016 to libretro";
     license = gpl2Plus;
     extraNativeBuildInputs = [ python27 ];
