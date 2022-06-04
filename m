From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pinentry_mac: use pregenerated nib files
Date: Sat, 04 Jun 2022 07:16:24 +0000
Message-ID: <176203.patch.b025c8cc5e8b@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203/commits/b025c8cc5e8b0a21456d715d5d8d068fa4a8d21b
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/mac.nix          |  51 +++++++++++++-----
 .../mac/Main.nib/keyedobjects-101300.nib      | Bin 0 -> 974 bytes
 .../pinentry/mac/Main.nib/keyedobjects.nib    | Bin 0 -> 1354 bytes
 .../mac/Pinentry.nib/keyedobjects-101300.nib  | Bin 0 -> 30301 bytes
 .../mac/Pinentry.nib/keyedobjects.nib         | Bin 0 -> 40124 bytes
 5 files changed, 38 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects-101300.nib
 create mode 100644 pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects.nib
 create mode 100644 pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects-101300.nib
 create mode 100644 pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects.nib

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index fbd5a3a31f95..daf2d82d66b0 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -6,11 +6,16 @@
 , libgpg-error
 , libiconv
 , texinfo
+, common-updater-scripts
+, writers
 , Cocoa
 }:
 
 stdenv.mkDerivation rec {
   pname = "pinentry-mac";
+
+  # NOTE: Don't update manually. Use passthru.updateScript on a Mac with XCode
+  # installed.
   version = "1.1.1.1";
 
   src = fetchFromGitHub {
@@ -20,8 +25,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-QnDuqFrI/U7aZ5WcOCp5vLE+w59LVvDGOFNQy9fSy70=";
   };
 
+  # use pregenerated nib files because generating them requires XCode
   postPatch = ''
-    substituteInPlace macosx/Makefile.am --replace ibtool /usr/bin/ibtool
+    cp -r ${./mac/Main.nib} macosx/Main.nib
+    cp -r ${./mac/Pinentry.nib} macosx/Pinentry.nib
+    chmod -R u+w macosx/*.nib
   '';
 
   nativeBuildInputs = [ autoreconfHook texinfo ];
@@ -29,25 +37,42 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-maintainer-mode" "--disable-ncurses" ];
 
-  # This is required to let ibtool run.
-  sandboxProfile = ''
-    (allow process-exec
-      (literal "/usr/bin/ibtool")
-      (regex "/Xcode.app/Contents/Developer/usr/bin/ibtool")
-      (regex "/Xcode.app/Contents/Developer/usr/bin/xcodebuild")
-      (literal "/usr/libexec/PlistBuddy"))
-    (allow file-read*)
-    (deny file-read* (subpath "/usr/local") (with no-log))
-    (allow file-write* (subpath "/private/var/folders"))
-  '';
-
   installPhase = ''
     mkdir -p $out/Applications
     mv macosx/pinentry-mac.app $out/Applications
   '';
 
+  enableParallelBuilding = true;
+
   passthru = {
     binaryPath = "Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac";
+    updateScript = writers.writeBash "update-pinentry-mac" ''
+      set -euxo pipefail
+
+      main() {
+        tag="$(queryLatestTag)"
+        ver="$(expr "$tag" : 'v\(.*\)')"
+
+        ${common-updater-scripts}/bin/update-source-version pinentry_mac "$ver"
+
+        cd ${lib.escapeShellArg ./.}
+        rm -rf mac
+        mkdir mac
+
+        srcDir="$(nix-build ../../../.. --no-out-link -A pinentry_mac.src)"
+        for path in "$srcDir"/macosx/*.xib; do
+          filename="''${path##*/}"
+          /usr/bin/ibtool --compile "mac/''${filename%.*}.nib" "$path"
+        done
+      }
+
+      queryLatestTag() {
+        curl -sS https://api.github.com/repos/GPGTools/pinentry/tags \
+          | jq -r '.[] | .name' | sort --version-sort | tail -1
+      }
+
+      main
+    '';
   };
 
   meta = {
diff --git a/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects-101300.nib b/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects-101300.nib
new file mode 100644
index 0000000000000000000000000000000000000000..18cc1c8b46f5547b00be9780dcea02c243071529
GIT binary patch
literal 974
zcmebCbaE_8&d4lFWn^Gr;9_84kYHe7Fk)a}kYr$BsA6DXuwY<d;A4WwnKLsmG&D3d
zHgz@iG&c7(w)8c&_BXXnY-yU>)IPnrc~)c7?56g)&CLrMn-?~AENbpp+T5|CwPS5-
z=cdNa&5fN~8auZ(wr*?e*xuOd7wn&um6}{q?44R!Jku}OF*!N4xHvN@Gbgj8(m6jb
zFEzO&zo@v!)5$kKr8FniFEKZDmZy_mab<ByYOY&;UP)*{N@7WBSZYymW`16;Uocct
zW`16AuV1iBYH>+sUSdgReqM)PuwGJSNosLF+|sbboYK_d34Xz0nZ=n&IjP~9c`5nj
z#Zy8({W6nW^OEyZQj1)33rZ@zQ!AJH1v_VC=A=01=am%Y=j5aoITxjZ4GvDt0lO09
zHgqreXQmWGZSiz+&PgmT4oXc+ElSNxPVI&YfV543`7fX-zbrE)wW!B07@@V@FW4tB
zDK)3hFW56LCo?ZK1#D!SUvN-<eo3#VlU_bJ5K|IM61)9^!PbCGosJfsAQM61+yyZl
z#O&}34$dzvN>1(c3)aibD=ACNnal-B1<eeMlem}|7#KRZSQr=>TDVvl7#JG3_!t-%
z+PU}{7#OB;2{14)^m7R^FfcT7i7_xROyv@1U|{G5lT)~u85kJaI67cqJ&|=HYbO^Q
z0|Uc!E_Mb6hE^_6I-9`7%fP_U#o5Ef!N9;Ug^QDcfuR?ywTZKjvyG$IFW9l5ASW{!
z9MC;n++bBaU{xRzqN>}mpui<HCpA5>B(;sBBL&I?SqQSK6KoZT2l7uR*jET1LIuQm
zAQ>SB28K>9VK6BICPf(-7-ldq&R}4g!N5F&fd%ZH2AJm<`WyU$J)Iy)*(I?g5iH<b
zT3nK!3lU`KZ14*XE-A{)OK0e9@C)`WElEtuNexad0V{=a9gB(*D;cIX_yzlACi$0^
k<fN8BlXHF%!^8$?f`O+XhK>fmV2B=&@qVSbNvTB)06x4qp#T5?

literal 0
HcmV?d00001

diff --git a/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects.nib b/pkgs/tools/security/pinentry/mac/Main.nib/keyedobjects.nib
new file mode 100644
index 0000000000000000000000000000000000000000..90635122ffdc699640a5d0f8dd2efbce27e03564
GIT binary patch
literal 1354
zcmYc)$jK}&F)+Bo$i&RT%ErzUp;DGwRGgWg7pan1l$?=SmRb~|Qj%W~p^~4Jm6}{q
zEX2Urwjf@B-!IrZwK6ru5vu4C2PYSIynvLalU{LUaY<^fTYg?iXhBM1Nop9xz*tWw
zJ%|}8i6w~wj17$I1r&JsR5i5>Oe}2Ny!C^_BVrPhlGC#bipuM_THD$?y8A*^@=9}Z
zZu1KW3JHsdiit}|N=eJe%E>FpD=Djl`2`2%=a<C#1v}^G<)tQ<Waj4;$M^;NXQmW~
zCFYc-7K7dC4{<m|B-Sq&%J)vKERGkD^b2-OPEIW@&P>Y8$t<Zv)+^u_9F|#}nUs?n
zo|%`DUtSz9AdW>jc7vc!$}cJoQ%TNAEG~|MI1Hq^fvJJLL83vdL8L*hfwe)dLAF7@
zLHv@Mgt|twU$8SswO?XxY6EivO9aflm$Y?s^`am~<t65(MnIUU#c_VY&ZWgA`MD5(
zEz;FT=rNQqGLG^KhK76bf(Eur+B&9YF@C|mr6q|;IjO;^C5uhX^+WxFgHuZ`8A@1M
zFSKglXb`?CVQXja;OOM+;u_%>9GqWTl$;vt7wnQ+T#}iW2ny(MzhIxlq|}^v0ad?X
z=Zwsp6zBZBlA`>aoYW%cqExV&;MAPd<dXa%uxErCI2-sH1REGGtGP>fcxuE82zWYy
z{Th^-mRgjWmz>(b+rZVpa>d8jPr}tTFet{;$u~cxG$$3LAFLe04JgVl%S=fviiYY3
zNjESwFf?#C@LbZ?2?+(OMKyX+m_8QKSifM$f`XjPWUzBV4vUP^Xb@=Nhr1#&2yC)I
z15dPLL4iwZPHK8$Noqt2lyOO0CnYsrK*TTDFEh!%v?M3B1Rn8=Q_}R~z!GqwOWHaa
znQ`#YcPuJOtX!Otr62AW3}#<4l*q|n<m3zvD$z^YI$4E_vh*(*N)+cWl9Fm*YG7&*
zy<{j+k-tRB$=Rxb39OC-ELNYtq@l5?xk0i)szJIzra@GINq|{^<&vR9r}csc;Y)@R
zJ^2e7KxXz&i1Q2fbb=%om&B69Mg95=91MaCQVc2#nhZt^<_w+;ehk?Rl?>GkwG0aw
zmND#QIKps=;XcDhhX0JxjCzb7j46!SjAe`!j8%*^jCG6+j7^L!jBSh^j9rX9j1w8>
zGR|jQ$heAeJ>xFM!;F_0uQJ|ae9ZWc@jc^5#&1l_Ozcd&OhQZ|OkzwDOv+3;Ojb-z
zOj%4hOnFQNOhrs3Ow~+%OcR(UF->8b%e0DVFVjh;(@bZX&NE$Py2kX9=?&9=W?p6y
zW-(?7W+`T6W>sc&W=&>oW^-l-W>@AI<^<+^<`U*+=62?O<|)k6nP)Q3W}eHuh<PdV
zD(1D!>zOw)Z)V=Xyq9@D^Fijr%tx7zGoN9;$b6akD)V*bo6NVF?=s(Ke#rcc`8o4T
d=6B5RnLjdrV_{_g113f=#lSETN<%3Y4gkoswr~Id

literal 0
HcmV?d00001

diff --git a/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects-101300.nib b/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects-101300.nib
new file mode 100644
index 0000000000000000000000000000000000000000..6df3d5f462270cba6188965979ce6a37612f41ef
GIT binary patch
literal 30301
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
Hpb-lI;n$d4

literal 0
HcmV?d00001

diff --git a/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects.nib b/pkgs/tools/security/pinentry/mac/Pinentry.nib/keyedobjects.nib
new file mode 100644
index 0000000000000000000000000000000000000000..aa8bca0d085e23023a740caee5748288b8ec3f43
GIT binary patch
literal 40124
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

literal 0
HcmV?d00001

