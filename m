From: "Omoroca13" <54456290+Omoroca13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] retroarch/cores: unmark broken (#102145)
Date: Sun, 08 Nov 2020 21:15:55 +0000
Message-ID: <103168.patch.e06cdf58ed16@nixpkgs.nixlore.dev>
In-Reply-To: <103168@nixpkgs.nixlore.dev>
References: <103168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103168/commits/e06cdf58ed16622cb5325bf3bdcb9e57389c0f34
X-GitHub-Login: jamal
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
