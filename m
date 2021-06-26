From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] Prepend dirname to rpaths
Date: Sat, 26 Jun 2021 23:34:00 +0000
Message-ID: <128262.patch.a976b08b07fd@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/a976b08b07fdf6984541cd2cf2a64b025bfb8626
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/aws-client-vpn/default.nix     | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index ad38499a65b4..9ba55e1cd7dc 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -48,21 +48,22 @@ stdenv.mkDerivation rec {
         zlib
       ]; in
     ''
-      for exe in "$out/awsvpnclient/AWS VPN Client" \
-                 "$out/awsvpnclient/Service/ACVC.GTK.Service" \
-                 "$out/awsvpnclient/createdump" \
-                 "$out/awsvpnclient/Service/createdump"
-      do
-        patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath $out/awsvpnclient:${libPath} "$exe"
-      done
+      patchPrefix() {
+        prefix="$1"
+        shift
+        for exe in "$@"; do
+          patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath "$prefix:${libPath}" "$prefix/$exe"
+        done
+
+        while IFS= read -r -d $'\0' elf; do
+          patchelf --set-rpath "$prefix:${libPath}" "$elf"
+        done < <(find $prefix -name '*.so' -maxdepth 1 -print0)
+      }
 
-      while IFS= read -r -d $'\0' file; do
-        patchelf --set-rpath $out/awsvpnclient:${libPath} "$file"
-      done < <(find $out/awsvpnclient -name '*.so' -print0)
+      patchPrefix $out/awsvpnclient "AWS VPN Client" createdump
+      patchPrefix $out/awsvpnclient/Service ACVC.GTK.Service createdump
 
-      for prog in "$out/awsvpnclient/AWS VPN Client" \
-                  "$out/awsvpnclient/Service/ACVC.GTK.Service"
-      do
+      for prog in "$out/awsvpnclient/AWS VPN Client" "$out/awsvpnclient/Service/ACVC.GTK.Service"; do
         wrapProgram "$prog" \
           --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
           --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
