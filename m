From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] Manually patch to add icu path
Date: Sat, 26 Jun 2021 23:33:50 +0000
Message-ID: <128262.patch.592643a21739@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/592643a217395ff15b1fea5318cd9a2166e0645d
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/aws-client-vpn/default.nix     | 33 +++++++++++--------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 029d0956dda4..0e7e2faf4f16 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -1,9 +1,9 @@
 { stdenv
 , lib
-, autoPatchelfHook
 , curl
 , dpkg
 , fetchurl
+, icu
 , kerberos
 , lttng-ust
 , zlib
@@ -18,18 +18,7 @@ stdenv.mkDerivation rec {
     sha256 = "0nxmx83wbzgx648fcw5rqbdzi6v93qkpcnbb6qf1z6zzpg17c4br";
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    dpkg
-  ];
-
-  buildInputs = [
-    curl
-    kerberos
-    lttng-ust
-    stdenv.cc.cc.lib
-    zlib
-  ];
+  nativeBuildInputs = [ dpkg ];
 
   unpackPhase = ''
     dpkg -x $src .
@@ -43,6 +32,24 @@ stdenv.mkDerivation rec {
     ln -s "$out/awsvpnclient/Service/ACVC.GTK.Service" "$out/bin/ACVC.GTK.Service"
   '';
 
+  postFixup = let libPath = lib.makeLibraryPath [
+    curl
+    icu
+    kerberos
+    lttng-ust
+    stdenv.cc.cc.lib
+    zlib
+  ]; in
+    ''
+      for file in "$out/awsvpnclient/AWS VPN Client" $out/awsvpnclient/Service/ACVC.GTK.Service; do
+        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath ${libPath} "$file"
+      done
+
+      while IFS= read -r -d $'\0' file; do
+        patchelf --set-rpath ${libPath} "$file"
+      done < <(find $out/awsvpnclient -name '*.so' -print0)
+    '';
+
   meta = with lib; {
     homepage = https://docs.aws.amazon.com/vpn/latest/clientvpn-user/client-vpn-user-what-is.html;
     description = "Managed client-based VPN service";
