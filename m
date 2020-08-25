From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmwareLinuxNonFree: 2020-05-19 -> 2020-07-21
Date: Tue, 25 Aug 2020 21:49:41 +0000
Message-ID: <94133.c680286893@nixpkgs.nixlore.dev>
In-Reply-To: <94133@nixpkgs.nixlore.dev>
References: <94133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94133#issuecomment-680286893
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running this, plus
```patch
From 0f566f14688940e9c05fe0f498b467d95f374be5 Mon Sep 17 00:00:00 2001
From: Herwig Hochleitner <herwig@bendlas.net>
Date: Sat, 22 Aug 2020 19:59:25 +0200
Subject: [PATCH] firmwareLinuxNonFree: 2020-07-21 -> 2020-08-17

---
 .../linux/firmware/firmware-linux-nonfree/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
index f8bc2aca4bf..c7a756366bc 100644
--- a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
+++ b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "firmware-linux-nonfree";
-  version = "2020-07-21";
+  version = "2020-08-17";
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
     rev = lib.replaceStrings ["-"] [""] version;
-    sha256 = "1cdwnmg5p0ph5fvfnb04agbymmh094jlw9vxmbr5m2xhsw2vshdn";
+    sha256 = "0c0m1qyrgqnqip5xqsi0sa80vqc5pl7kqa7mmq908vwn09c11z7j";
   };
 
   installFlags = [ "DESTDIR=$(out)" ];
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = "03yy3mmlfnc3gksn1h0wbqzaan8irph1rsplb3pipwlmnxchvwr3";
+  outputHash = "0c40mbmhvjm0w09x1ja7bwfgnjj7y8x9pig50dnc1wj7hcy62c1z";
 
   meta = with stdenv.lib; {
     description = "Binary firmware collection packaged by kernel.org";
-- 
2.28.0
```
