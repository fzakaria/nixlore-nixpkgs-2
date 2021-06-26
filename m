From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] Patch all executables, wrap all entry points
Date: Sat, 26 Jun 2021 23:33:53 +0000
Message-ID: <128262.patch.e1b01d74908a@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/e1b01d74908aa9e4f64332096f97830144525446
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/aws-client-vpn/default.nix     | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 290c511496fc..f3bf367f1991 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -47,11 +47,22 @@ stdenv.mkDerivation rec {
         lttng-ust
         stdenv.cc.cc.lib
         zlib
-      ]; in
-    ''
-      exes=("$out/awsvpnclient/AWS VPN Client" $out/awsvpnclient/Service/ACVC.GTK.Service)
+      ];
+
+      executables = [
+        "AWS VPN Client"
+        "Service/ACVC.GTK.Service"
+        "createdump"
+        "Service/createdump"
+      ];
 
-      for file in "''${exes[@]}"; do
+      entryPoints = [
+        "AWS VPN Client"
+        "Service/ACVC.GTK.Service"
+      ];
+    in
+    ''
+      for file in ${lib.concatMapStringsSep " " (s: ''"$out/awsvpnclient/${s}"'') executables}; do
         patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath ${libPath} "$file"
       done
 
@@ -59,7 +70,7 @@ stdenv.mkDerivation rec {
         patchelf --set-rpath ${libPath} "$file"
       done < <(find $out/awsvpnclient -name '*.so' -print0)
 
-      for file in "''${exes[@]}"; do
+      for file in ${lib.concatMapStringsSep " " (s: ''"$out/awsvpnclient/${s}"'') entryPoints}; do
         wrapProgram "$file" \
           --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
           --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
