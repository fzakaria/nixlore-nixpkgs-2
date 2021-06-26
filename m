From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] Simplify
Date: Sat, 26 Jun 2021 23:33:55 +0000
Message-ID: <128262.patch.fb6c3102a8fd@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/fb6c3102a8fdc2864dab6c869ccf43f3db780b38
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/aws-client-vpn/default.nix     | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 000d8d71eae0..9b96b7976ecf 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -47,31 +47,24 @@ stdenv.mkDerivation rec {
         lttng-ust
         stdenv.cc.cc.lib
         zlib
-      ];
-
-      executables = [
-        "AWS VPN Client"
-        "Service/ACVC.GTK.Service"
-        "createdump"
-        "Service/createdump"
-      ];
-
-      entryPoints = [
-        "AWS VPN Client"
-        "Service/ACVC.GTK.Service"
-      ];
-    in
+      ]; in
     ''
-      for file in ${lib.concatMapStringsSep " " (s: ''"$out/awsvpnclient/${s}"'') executables}; do
-        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath $out/awsvpnclient:${libPath} "$file"
+      for exe in "$out/awsvpnclient/AWS VPN Client" \
+                 "$out/awsvpnclient/Service/ACVC.GTK.Service" \
+                 "$out/awsvpnclient/createdump" \
+                 "$out/awsvpnclient/Service/createdump"
+      do
+        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath $out/awsvpnclient:${libPath} "$exe"
       done
 
       while IFS= read -r -d $'\0' file; do
         patchelf --set-rpath $out/awsvpnclient:${libPath} "$file"
       done < <(find $out/awsvpnclient -name '*.so' -print0)
 
-      for file in ${lib.concatMapStringsSep " " (s: ''"$out/awsvpnclient/${s}"'') entryPoints}; do
-        wrapProgram "$file" \
+      for prog in "$out/awsvpnclient/AWS VPN Client" \
+                  "$out/awsvpnclient/Service/ACVC.GTK.Service"
+      do
+        wrapProgram "$prog" \
           --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
           --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
           "''${gappsWrapperArgs[@]}"
