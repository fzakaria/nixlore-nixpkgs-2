From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddclient: do patching in postPatch, move outputs to canonical place
Date: Sun, 15 May 2022 23:55:36 +0000
Message-ID: <173208.patch.27dd62b9e58a@nixpkgs.nixlore.dev>
In-Reply-To: <173208@nixpkgs.nixlore.dev>
References: <173208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173208/commits/27dd62b9e58a8b31ea59cf40f4d0f804f1ab3bd7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ddclient/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index e4bb685b518e..edcdfc58154e 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -4,6 +4,9 @@ perlPackages.buildPerlPackage rec {
   pname = "ddclient";
   version = "3.9.1";
 
+  # perl packages by default get devdoc which isn't present
+  outputs = [ "out" ];
+
   src = fetchFromGitHub {
     owner = "ddclient";
     repo = "ddclient";
@@ -11,13 +14,8 @@ perlPackages.buildPerlPackage rec {
     sha256 = "0hf377g4j9r9sac75xp17nk2h58mazswz4vkg4g2gl2yyhvzq91w";
   };
 
-  # perl packages by default get devdoc which isn't present
-  outputs = [ "out" ];
-
-  buildInputs = with perlPackages; [ IOSocketSSL DigestSHA1 DataValidateIP JSONPP IOSocketInet6 ];
-
   # Use iproute2 instead of ifconfig
-  preConfigure = ''
+  postPatch = ''
     touch Makefile.PL
     substituteInPlace ddclient \
       --replace 'in the output of ifconfig' 'in the output of ip addr show' \
@@ -26,6 +24,8 @@ perlPackages.buildPerlPackage rec {
       --replace '/usr/bin/perl' '${perl}/bin/perl' # Until we get the patchShebangs fixed (issue #55786) we need to patch this manually
   '';
 
+  buildInputs = with perlPackages; [ IOSocketSSL DigestSHA1 DataValidateIP JSONPP IOSocketInet6 ];
+
   installPhase = ''
     runHook preInstall
 
