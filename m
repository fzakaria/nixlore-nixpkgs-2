From: "Matthew Wittmann" <mwittmann@safegraph.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] Move awsvpnclient under lib
Date: Sat, 26 Jun 2021 23:34:03 +0000
Message-ID: <128262.patch.48375ff586ed@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/48375ff586ed799e1edbdb16bdfacc322b597bbf
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/aws-client-vpn/default.nix     | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index c90ef73ec35d..b98e99126b5a 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -29,10 +29,11 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp -av etc opt/awsvpnclient usr/share $out
-    ln -s "$out/awsvpnclient/AWS VPN Client" "$out/bin/AWS VPN Client"
-    ln -s "$out/awsvpnclient/Service/ACVC.GTK.Service" "$out/bin/ACVC.GTK.Service"
+    mkdir -p $out/bin $out/lib
+    cp -av opt/awsvpnclient $out/lib/awsvpnclient
+    cp -av etc usr/share $out
+    ln -s "$out/lib/awsvpnclient/AWS VPN Client" "$out/bin/AWS VPN Client"
+    ln -s "$out/lib/awsvpnclient/Service/ACVC.GTK.Service" "$out/bin/ACVC.GTK.Service"
   '';
 
   dontWrapGApps = true;
@@ -62,17 +63,19 @@ stdenv.mkDerivation rec {
         done < <(find $prefix -name '*.so' -maxdepth 1 -print0)
       }
 
-      patchPrefix $out/awsvpnclient "AWS VPN Client" createdump
-      patchPrefix $out/awsvpnclient/Service ACVC.GTK.Service createdump
+      patchPrefix $out/lib/awsvpnclient "AWS VPN Client" createdump
+      patchPrefix $out/lib/awsvpnclient/Service ACVC.GTK.Service createdump
 
-      for prog in $out/awsvpnclient/"AWS VPN Client" $out/awsvpnclient/Service/ACVC.GTK.Service; do
+      for prog in $out/lib/awsvpnclient/"AWS VPN Client" $out/lib/awsvpnclient/Service/ACVC.GTK.Service; do
         wrapProgram "$prog" \
           --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-          --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
+          --set NIX_REDIRECTS /opt/awsvpnclient=$out/lib/awsvpnclient \
           "''${gappsWrapperArgs[@]}"
       done
     '';
 
+  dontStrip = true;
+
   meta = with lib; {
     homepage = "https://docs.aws.amazon.com/vpn/latest/clientvpn-user/client-vpn-user-what-is.html";
     description = "Managed client-based VPN service";
