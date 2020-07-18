From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] vivado: don't unpack in buildPhase
Date: Sat, 18 Jul 2020 18:58:08 +0000
Message-ID: <93436.patch.b6b9012288f7@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/b6b9012288f70a30319fbfdaed697908426e8d9e
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/vivado/default.nix      | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index b3d543a23587..b1ab72c2ba4b 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -48,13 +48,7 @@ stdenv.mkDerivation rec {
     sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
   };
 
-  dontUnpack = true;
-
   buildPhase = ''
-    echo "unpacking $src..."
-    mkdir extracted
-    tar xzf $src -C extracted --strip-components=1
-
     echo "running installer..."
 
     cat <<EOF > install_config.txt
@@ -69,25 +63,24 @@ stdenv.mkDerivation rec {
     CreateFileAssociation=0
     EOF
 
-    patchShebangs extracted
+    patchShebangs .
 
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-             extracted/tps/lnx64/jre/bin/java
+             tps/lnx64/jre/bin/java
 
     mkdir -p $out/opt
 
-    sed -i -- 's|/bin/rm|rm|g' extracted/xsetup
+    sed -i -- 's|/bin/rm|rm|g' xsetup
 
     # The installer will be killed as soon as it says that post install tasks have failed.
     # This is required because it tries to run the unpatched scripts to check if the installation
     # has succeeded. However, these scripts will fail because they have not been patched yet,
     # and the installer will proceed to delete the installation if not killed.
-    (extracted/xsetup --agree 3rdPartyEULA,WebTalkTerms,XilinxEULA --batch Install --config install_config.txt || true) | while read line
+    (./xsetup --agree 3rdPartyEULA,WebTalkTerms,XilinxEULA --batch Install --config install_config.txt || true) | while read line
     do
-        [[ "''${line}" == *"Execution of Pre/Post Installation Tasks Failed"* ]] && echo "killing installer!" && ((pkill -9 -f "extracted/tps/lnx64/jre/bin/java") || true)
+        [[ "''${line}" == *"Execution of Pre/Post Installation Tasks Failed"* ]] && echo "killing installer!" && ((pkill -9 -f "tps/lnx64/jre/bin/java") || true)
         echo ''${line}
     done
-    rm -rf extracted
     # Patch installed files
     patchShebangs $out/opt/Vivado/2017.2/bin
     patchShebangs $out/opt/SDK/2017.2/bin
