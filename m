From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] vivado: migrate builder.sh to buildPhase
Date: Sat, 18 Jul 2020 18:58:05 +0000
Message-ID: <93436.patch.5b45e40aac53@nixpkgs.nixlore.dev>
In-Reply-To: <93436@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436/commits/5b45e40aac53af083d87df00e2b1381f15f304a2
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/vivado/default.nix    | 78 ++++++++++++++++++-
 1 file changed, 77 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
index bb972e3897f1..d077e1b03198 100644
--- a/pkgs/applications/science/electronics/vivado/default.nix
+++ b/pkgs/applications/science/electronics/vivado/default.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
     coreutils
   ];
 
-  builder = ./builder.sh;
   inherit ncurses5;
 
   # requireFile prevents rehashing each time, which saves time during
@@ -51,6 +50,83 @@ stdenv.mkDerivation rec {
     sha256 = "06pb4wjz76wlwhhzky9vkyi4aq6775k63c2kw3j9prqdipxqzf9j";
   };
 
+  dontUnpack = true;
+
+  buildPhase = ''
+    source $stdenv/setup
+
+    echo "unpacking $src..."
+    mkdir extracted
+    tar xzf $src -C extracted --strip-components=1
+
+    echo "running installer..."
+
+    cat <<EOF > install_config.txt
+    Edition=Vivado HL WebPACK
+    Destination=$out/opt
+    Modules=Software Development Kit (SDK):1,DocNav:0,Kintex UltraScale:0,Zynq-7000:1,System Generator for DSP:0,Artix-7:1,Kintex-7:0
+    InstallOptions=Acquire or Manage a License Key:0,Enable WebTalk for SDK to send usage statistics to Xilinx:0
+    CreateProgramGroupShortcuts=0
+    ProgramGroupFolder=Xilinx Design Tools
+    CreateShortcutsForAllUsers=0
+    CreateDesktopShortcuts=0
+    CreateFileAssociation=0
+    EOF
+
+    patchShebangs extracted
+
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+             extracted/tps/lnx64/jre/bin/java
+
+    mkdir -p $out/opt
+
+    sed -i -- 's|/bin/rm|rm|g' extracted/xsetup
+
+    # The installer will be killed as soon as it says that post install tasks have failed.
+    # This is required because it tries to run the unpatched scripts to check if the installation
+    # has succeeded. However, these scripts will fail because they have not been patched yet,
+    # and the installer will proceed to delete the installation if not killed.
+    (extracted/xsetup --agree 3rdPartyEULA,WebTalkTerms,XilinxEULA --batch Install --config install_config.txt || true) | while read line
+    do
+        [[ "''${line}" == *"Execution of Pre/Post Installation Tasks Failed"* ]] && echo "killing installer!" && ((pkill -9 -f "extracted/tps/lnx64/jre/bin/java") || true)
+        echo ''${line}
+    done
+    rm -rf extracted
+    # Patch installed files
+    patchShebangs $out/opt/Vivado/2017.2/bin
+    patchShebangs $out/opt/SDK/2017.2/bin
+    echo "Shebangs patched"
+    # Hack around lack of libtinfo in NixOS
+    ln -s $ncurses/lib/libncursesw.so.6 $out/opt/Vivado/2017.2/lib/lnx64.o/libtinfo.so.5
+    ln -s $ncurses/lib/libncursesw.so.6 $out/opt/SDK/2017.2/lib/lnx64.o/libtinfo.so.5
+    # Patch ELFs
+    for f in $out/opt/Vivado/2017.2/bin/unwrapped/lnx64.o/*
+    do
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f || true
+    done
+    for f in $out/opt/SDK/2017.2/bin/unwrapped/lnx64.o/*
+    do
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $f || true
+    done
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/opt/SDK/2017.2/eclipse/lnx64.o/eclipse
+    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/opt/SDK/2017.2/tps/lnx64/jre/bin/java
+    echo "ELFs patched"
+    wrapProgram $out/opt/Vivado/2017.2/bin/vivado --prefix LD_LIBRARY_PATH : "$libPath"
+    wrapProgram $out/opt/SDK/2017.2/bin/xsdk --prefix LD_LIBRARY_PATH : "$libPath"
+    wrapProgram $out/opt/SDK/2017.2/eclipse/lnx64.o/eclipse --prefix LD_LIBRARY_PATH : "$libPath"
+    wrapProgram $out/opt/SDK/2017.2/tps/lnx64/jre/bin/java --prefix LD_LIBRARY_PATH : "$libPath"
+    # wrapProgram on its own will not work because of the way the Vivado script runs ./launch
+    # Therefore, we need Even More Patches...
+    sed -i -- 's|`basename "\$0"`|vivado|g' $out/opt/Vivado/2017.2/bin/.vivado-wrapped
+    sed -i -- 's|`basename "\$0"`|xsdk|g' $out/opt/SDK/2017.2/bin/.xsdk-wrapped
+    # Add vivado and xsdk to bin folder
+    mkdir $out/bin
+    ln -s $out/opt/Vivado/2017.2/bin/vivado $out/bin/vivado
+    ln -s $out/opt/SDK/2017.2/bin/xsdk $out/bin/xsdk
+  '';
+
+  dontInstall = true;
+
   libPath = lib.makeLibraryPath [
     stdenv.cc.cc
     ncurses5
