From: "Elia Argentieri" <elia@elinvention.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddclient: 3.9.1 -> 3.10.0
Date: Sun, 11 Dec 2022 18:10:24 +0000
Message-ID: <205658.patch.0e7da10dae1f@nixpkgs.nixlore.dev>
In-Reply-To: <205658@nixpkgs.nixlore.dev>
References: <205658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205658/commits/0e7da10dae1f162628d954c3da5a7b5ef7a20dbf
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ddclient/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index e4bb685b518e..e019aaf13d66 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -2,13 +2,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "ddclient";
-  version = "3.9.1";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     owner = "ddclient";
     repo = "ddclient";
     rev = "v${version}";
-    sha256 = "0hf377g4j9r9sac75xp17nk2h58mazswz4vkg4g2gl2yyhvzq91w";
+    sha256 = "wWUkjXwVNZRJR1rXPn3IkDRi9is9vsRuNC/zq8RpB1E=";
   };
 
   # perl packages by default get devdoc which isn't present
@@ -19,7 +19,7 @@ perlPackages.buildPerlPackage rec {
   # Use iproute2 instead of ifconfig
   preConfigure = ''
     touch Makefile.PL
-    substituteInPlace ddclient \
+    substituteInPlace ddclient.in \
       --replace 'in the output of ifconfig' 'in the output of ip addr show' \
       --replace 'ifconfig -a' '${iproute2}/sbin/ip addr show' \
       --replace 'ifconfig $arg' '${iproute2}/sbin/ip addr show $arg' \
@@ -29,8 +29,8 @@ perlPackages.buildPerlPackage rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 ddclient $out/bin/ddclient
-    install -Dm644 -t $out/share/doc/ddclient COP* ChangeLog README.* RELEASENOTE
+    install -Dm755 ddclient.in $out/bin/ddclient
+    install -Dm644 -t $out/share/doc/ddclient COP* ChangeLog.md README.*
 
     runHook postInstall
   '';
