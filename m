From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mononoki: 1.3 -> 1.5
Date: Mon, 21 Nov 2022 17:28:00 +0000
Message-ID: <202217.patch.a81be5fc7694@nixpkgs.nixlore.dev>
In-Reply-To: <202217@nixpkgs.nixlore.dev>
References: <202217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202217/commits/a81be5fc7694295f20a2bdbf70040f4e0fbefec7
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mononoki/default.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/data/fonts/mononoki/default.nix b/pkgs/data/fonts/mononoki/default.nix
index d48332b4a27f..36cb94016e6d 100644
--- a/pkgs/data/fonts/mononoki/default.nix
+++ b/pkgs/data/fonts/mononoki/default.nix
@@ -1,22 +1,22 @@
 { lib, fetchzip }:
 
-let
-  version = "1.3";
-in fetchzip {
-  name = "mononoki-${version}";
-
-  url = "https://github.com/madmalik/mononoki/releases/download/${version}/mononoki.zip";
+fetchzip {
+  pname = "mononoki";
+  version = "1.5";
+  url = "https://github.com/madmalik/mononoki/releases/download/1.5/mononoki.zip";
+  sha256 = "IM+D1AONLuOFy1wq114IsXKehJIliOgALKbRbIj/cX8=";
+  stripRoot = false;
 
   postFetch = ''
-    mkdir -p $out/share/fonts/mononoki
-    unzip -j $downloadedFile -d $out/share/fonts/mononoki
+    mkdir -pv $out/share/fonts/{opentype,truetype}
+    cp -v $out/*.otf $out/share/fonts/opentype
+    cp -v $out/*.ttf $out/share/fonts/truetype
   '';
 
-  sha256 = "sha256-K2uOpJRmQ1NcDZfh6rorCF0MvGHFCsSW8J7Ue9OC/OY=";
-
   meta = with lib; {
-    homepage = "https://github.com/madmalik/mononoki";
     description = "A font for programming and code review";
+    homepage = "https://madmalik.github.io/mononoki/";
+    maintainers = with maintainers; [ totoroot ];
     license = licenses.ofl;
     platforms = platforms.all;
   };
