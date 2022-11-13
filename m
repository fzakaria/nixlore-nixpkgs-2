From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: add desktop item and icon
Date: Sun, 13 Nov 2022 20:47:02 +0000
Message-ID: <201079.patch.6821c5f47d2a@nixpkgs.nixlore.dev>
In-Reply-To: <201079@nixpkgs.nixlore.dev>
References: <201079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201079/commits/6821c5f47d2ae81eea008404ede97c22191bf2d8
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix |  14 +++++++++++++-
 pkgs/tools/networking/burpsuite/icon.png    | Bin 0 -> 924 bytes
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/burpsuite/icon.png

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 846c966d00c4..5750cab94e4a 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, jdk11, runtimeShell, unzip, chromium }:
+{ lib, stdenv, fetchurl, makeDesktopItem, jdk11, runtimeShell, unzip, chromium }:
 
 stdenv.mkDerivation rec {
   pname = "burpsuite";
@@ -13,6 +13,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-BLX/SgHctXciOZoA6Eh4zuDJoxNSZgvoj2Teg1fV80g=";
   };
 
+  desktopItem = makeDesktopItem rec {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    desktopName = "Burp Suite Community Edition";
+    comment = meta.description;
+    categories = [ "Development" "Security" "System" ];
+  };
+
   dontUnpack = true;
   dontBuild = true;
   installPhase = ''
@@ -26,6 +35,9 @@ stdenv.mkDerivation rec {
     exec ${jdk11}/bin/java -jar ${src} "$@"' > $out/bin/burpsuite
     chmod +x $out/bin/burpsuite
 
+    install -Dm644 ${./icon.png} $out/share/pixmaps/${pname}.png
+    cp -r ${desktopItem}/share/applications $out/share
+
     runHook postInstall
   '';
 
diff --git a/pkgs/tools/networking/burpsuite/icon.png b/pkgs/tools/networking/burpsuite/icon.png
new file mode 100644
index 0000000000000000000000000000000000000000..d3cbdb9b55f373f1d20dc4d5b7ccb96ac13bfecd
GIT binary patch
literal 924
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9o4kiW$23787oeT^NoCO|{#S9GG!XV7ZFl&wk
z0|SF(iEBhjaDG}zd16s2gJVj5QmTSyZen_BP-<dIW#P$G8wLhuO-~ockcwMxqWpa>
z2T0VfRZ*LL{OzNIZ{1FvHR$W><}CWiAZKDEBy>2fDXqDi@z~7;?yUTADvmw>jXW+i
zACBd{edy6aUdss@(z6<x#cr*A9VH)awyW$Q@AbU+7u(Y+-=EI@UU&L;?fdHc>yMm`
z-ae7dE%3^e`bBr{)|;v1v~f;y_~ER?B;DC}tCcOVK+NiBSz^RPr=^TX4|c4`QFc*!
zkj7xZAi=Q3aPvtPiH4&|A1m4xG8xSDNnUKX`DV;Fj*~4Dyc!rA{#Wn58}_bCX7B$;
z`=%r&FuZvG{&kVXlX-h*Dt`3mIwn+Pwf@eF_mit%v=+V<^KWLnku#kwmbr+3yVQe2
z-3A_O)b#dm^x8j%LAdq9o3&xD3vb-?T{izdv#^`(yN7*zuPokdFqyaah@k;P!lSZs
zYweET?-p*D>QE*5bN-RNuM5M^)cxfAt;(P*e&}aY{idd6F*+x7>{}<E3FWl5fBbT1
zp}|cJzMrB$nY`bh>+8^AW_EbLRgSf=Jk70Tu1Hqf)~nUci#Hb+Tu}YKA=~j!?Y_OM
zWArty3U+K#-#^zOa@kLYf*XPAzm}a2|5*B|_vj|C$<qbY)*XL4O<4TKM4@(B%fd#+
zf}LznemcF5SS!=vvgpUEzdOt3#D*8`J<0Is<BywKt0fqC7}yw?4@fdzSa$yWoZUC#
zf{u%1i8~5-rEk>Eb&cjY(E6JHm6X2A^UqruGmfgN{OjOYcs#&T;a}WyX1f(C(~Nlj
z7jmWYXYFsj;PK+va{1YB<=flu-IH_GwflWfJ+I}J(5|gYhNm~Ft8Wl-)l56jF8_3Y
zd*8F`zkW9yO_G%Uddha^dheYdY<hZqVnt5>_xdn@*}*qQxCDJqU6{FjU$A)W7q$gr
z7jNvezI5+pchWAVfbNVti{#nsBu>tWa(SHGz4L}pPtKOEUwb8=G1VEo+~VXSeEH<z
z@Hm6#jIAANg<l>viJN-tRxedpw@B=K-Hdbj>&;*NTypJ5Xh+7KQ#|{xd3=p_X2=rk
z{r_!d^vu>mwRJ*eL7j)qCnxZIwU{2Zr{wUN%uknk{Sv=C__}1qH5Zr5oDF69auTh&
i%nghTJN}9$FbMCKzb5_2|0e?j1B0ilpUXO@geCy~Y^%fo

literal 0
HcmV?d00001

