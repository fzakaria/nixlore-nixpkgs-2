From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] Add wrapGAppsHook, redirect from /opt/awsvpnclient
Date: Sat, 26 Jun 2021 23:33:52 +0000
Message-ID: <128262.patch.113991913769@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/113991913769742450183a94a40bf99da2059e17
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/aws-client-vpn/default.nix     | 37 +++++++++++++------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 5486ed5d8a5c..290c511496fc 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -6,7 +6,9 @@
 , gtk3
 , icu
 , kerberos
+, libredirect
 , lttng-ust
+, wrapGAppsHook
 , zlib
 }:
 
@@ -19,7 +21,7 @@ stdenv.mkDerivation rec {
     sha256 = "0nxmx83wbzgx648fcw5rqbdzi6v93qkpcnbb6qf1z6zzpg17c4br";
   };
 
-  nativeBuildInputs = [ dpkg ];
+  nativeBuildInputs = [ dpkg wrapGAppsHook ];
 
   unpackPhase = ''
     dpkg -x $src .
@@ -33,23 +35,36 @@ stdenv.mkDerivation rec {
     ln -s "$out/awsvpnclient/Service/ACVC.GTK.Service" "$out/bin/ACVC.GTK.Service"
   '';
 
-  postFixup = let libPath = lib.makeLibraryPath [
-    curl
-    gtk3
-    icu
-    kerberos
-    lttng-ust
-    stdenv.cc.cc.lib
-    zlib
-  ]; in
+  dontWrapGApps = true;
+
+  postFixup =
+    let
+      libPath = lib.makeLibraryPath [
+        curl
+        gtk3
+        icu
+        kerberos
+        lttng-ust
+        stdenv.cc.cc.lib
+        zlib
+      ]; in
     ''
-      for file in "$out/awsvpnclient/AWS VPN Client" $out/awsvpnclient/Service/ACVC.GTK.Service; do
+      exes=("$out/awsvpnclient/AWS VPN Client" $out/awsvpnclient/Service/ACVC.GTK.Service)
+
+      for file in "''${exes[@]}"; do
         patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath ${libPath} "$file"
       done
 
       while IFS= read -r -d $'\0' file; do
         patchelf --set-rpath ${libPath} "$file"
       done < <(find $out/awsvpnclient -name '*.so' -print0)
+
+      for file in "''${exes[@]}"; do
+        wrapProgram "$file" \
+          --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+          --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
+          "''${gappsWrapperArgs[@]}"
+      done
     '';
 
   meta = with lib; {
