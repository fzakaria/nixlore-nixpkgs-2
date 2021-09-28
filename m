From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 returns 404 when downloading driver
Date: Tue, 28 Sep 2021 21:04:20 +0000
Message-ID: <139559.c929623901@nixpkgs.nixlore.dev>
In-Reply-To: <139559@nixpkgs.nixlore.dev>
References: <139559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139559#issuecomment-929623901
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was fixed in #135142 but wasn't backported
i now added the backport label so it will be backported

btw @kylesferrazza there's a update available but it changed the structure of the package therefore i will not update it
```diff
diff --git a/pkgs/misc/cups/drivers/canon/default.nix b/pkgs/misc/cups/drivers/canon/default.nix
index 93bc1f79e25..b6b5e031193 100644
--- a/pkgs/misc/cups/drivers/canon/default.nix
+++ b/pkgs/misc/cups/drivers/canon/default.nix
@@ -17,14 +17,22 @@ let
   i686_NIX_GCC = pkgsi686Linux.callPackage ({ gcc }: gcc) { };
   i686_libxml2 = pkgsi686Linux.callPackage ({ libxml2 }: libxml2) { };
 
-  commonVer = "4.10";
-  version = "3.70";
-  dl = "4/0100010264/01";
+  # to get the values for these
+  # https://asia.canon/en/support/0100924010
+  # ctrl+shift+i -> ctrl+shift+c -> select the download text and copy the data-url
+  # curl -I -S "THEURL" | grep location
+  # for example curl -I -S "https://pdisp01.c-wss.com/gdl/WWUFORedirectTarget.do?id=MDEwMDAwOTI0MDIw&cmp=ACB&lang=EN" | grep location
+
+  # save the final url with web.archive.org
+  # http://web.archive.org/web/20210928205219/http://gdlp01.c-wss.com/gds/0/0100009240/20/linux-UFRII-drv-v540-uken-21.tar.gz
+  # There is no more commonVer = "4.10";
+  version = "5.40";
+  dl = "0/0100009240/20";
 
   versionNoDots = builtins.replaceStrings [ "." ] [ "" ] version;
   src_canon = fetchurl {
-    url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-uken-07.tar.gz";
-    sha256 = "01nxpg3h1c64p5skxv904fg5c4sblmif486vkij2v62wwn6l65pz";
+    url = "http://gdlp01.c-wss.com/gds/${dl}/linux-UFRII-drv-v${versionNoDots}-uken-21.tar.gz";
+    sha256 = "sha256-P+Drf7hSLLoGUeWI0XIebVvxBs5DOdtRC3w8GL9YA+U=";
   };
 
 in
@@ -36,6 +44,7 @@ stdenv.mkDerivation {
   src = src_canon;
 
   postUnpack = ''
+    ls -R
     (cd $sourceRoot; tar -xzf Sources/cndrvcups-common-${commonVer}-1.tar.gz)
     (cd $sourceRoot; tar -xzf Sources/cndrvcups-lb-${version}-1.tar.gz)
   '';
```
