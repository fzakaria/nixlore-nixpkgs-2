From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniscan: init at 6.3
Date: Wed, 03 Aug 2022 13:33:49 +0000
Message-ID: <185017.patch.0bbdb58704bf@nixpkgs.nixlore.dev>
In-Reply-To: <185017@nixpkgs.nixlore.dev>
References: <185017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185017/commits/0bbdb58704bf4a173dcf2005ac65ca924dc19299
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/uniscan/default.nix       | 134 ++++++++++++++++++
 .../uniscan/missing-config-warning.patch      |  13 ++
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 151 insertions(+)
 create mode 100644 pkgs/tools/security/uniscan/default.nix
 create mode 100644 pkgs/tools/security/uniscan/missing-config-warning.patch

diff --git a/pkgs/tools/security/uniscan/default.nix b/pkgs/tools/security/uniscan/default.nix
new file mode 100644
index 000000000000..5e9aba2f4ca4
--- /dev/null
+++ b/pkgs/tools/security/uniscan/default.nix
@@ -0,0 +1,134 @@
+{ lib, stdenv, fetchgit, perl, perlPackages, makeWrapper, copyDesktopItems, makeDesktopItem, xterm }:
+
+let
+  version = "6.3";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/uniscan/code";
+    rev = "ef359f890ddff036544d6a733d540ebfd9be6981";
+    sha256 = "0rxhps396cpc51svlrzdjg05000wx4craqg700na6393qhngh8iv";
+  };
+
+  metaCommon = with lib; {
+    description = "A simple Remote File Include, Local File Include and Remote Command Execution vulnerability scanner";
+    homepage = "https://sourceforge.net/projects/uniscan/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+
+  uniscan = perlPackages.buildPerlPackage rec {
+    pname = "uniscan";
+    inherit version src;
+
+    outputs = [ "out" ];
+
+    # Add a helpful message prompting the user to create a config file
+    patches = [ ./missing-config-warning.patch ];
+
+    postPatch = ''
+      substituteAllInPlace Uniscan/Configure.pm
+
+      # Replace relative path to data files with store path
+      substituteInPlace uniscan.pl \
+        --replace '"Files"' "\"$out/share/uniscan/Files\"" \
+        --replace '"Directory"' "\"$out/share/uniscan/Directory\""
+      substituteInPlace Uniscan/Configure.pm \
+        --replace "Languages/" "$out/share/uniscan/Languages/"
+      substituteInPlace Uniscan/FingerPrint.pm \
+        --replace "DB/" "$out/share/uniscan/DB/"
+      substituteInPlace Uniscan/Factory.pm \
+        --replace "Plugins/" "$out/share/uniscan/Plugins/"
+      substituteInPlace Uniscan/Crawler.pm \
+        --replace "./Plugins/" "$out/share/uniscan/Plugins/"
+      substituteInPlace Uniscan/Scan.pm \
+        --replace "./Plugins/" "$out/share/uniscan/Plugins/"
+      substituteInPlace Uniscan/Stress.pm \
+        --replace "./Plugins/" "$out/share/uniscan/Plugins/"
+
+      rm uniscan_gui.pl
+    '';
+
+    nativeBuildInputs = [
+      makeWrapper
+    ];
+
+    buildInputs = with perlPackages; [
+      Moose
+      LWP
+      LWPProtocolHttps
+      DevelOverloadInfo
+    ];
+
+    dontConfigure = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share
+      cp -r . $out/share/uniscan
+
+      runHook postInstall
+    '';
+
+    postFixup = ''
+      makeWrapper "$out/share/uniscan/uniscan.pl" $out/bin/uniscan.pl \
+        --set PERL5LIB "$PERL5LIB:$out/share/uniscan"
+    '';
+
+    meta = metaCommon // {
+      mainProgram = "uniscan.pl";
+    };
+  };
+
+  uniscan-gui = stdenv.mkDerivation rec {
+    pname = "uniscan-gui";
+    inherit version src;
+
+    postPatch = ''
+      substituteInPlace uniscan_gui.pl \
+        --replace "xterm" "${xterm}/bin/xterm" \
+        --replace "perl uniscan.pl" "${uniscan}/bin/uniscan.pl"
+    '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = pname;
+        desktopName = "Uniscan GUI";
+        exec = "uniscan_gui.pl";
+        comment = "A simple Remote File Include, Local File Include and Remote Command Execution vulnerability scanner";
+        categories = [ "Utility" "Security" ];
+        startupNotify = false;
+      })
+    ];
+
+    nativeBuildInputs = [
+      makeWrapper
+      copyDesktopItems
+    ];
+
+    buildInputs = [
+      (perl.withPackages (p: with p; [ Tk ]))
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 uniscan_gui.pl $out/bin/uniscan_gui.pl
+
+      runHook postInstall
+    '';
+
+  postFixup = ''
+    # 1. Ensure that a uniscan.conf exists in the current directory, or instantiate it
+    # 2. Ensure that reports/ exists in the current directory, or instantiate it
+    wrapProgram $out/bin/uniscan_gui.pl \
+      --run "test -f uniscan.conf || (cp ${uniscan}/share/uniscan/uniscan.conf . && chmod +w uniscan.conf)" \
+      --run "test -d report || (cp -r ${uniscan}/share/uniscan/report . && chmod -R +w report)"
+  '';
+
+    meta = metaCommon // {
+      mainProgram = "uniscan_gui.pl";
+    };
+  };
+in
+{ inherit uniscan uniscan-gui; }
diff --git a/pkgs/tools/security/uniscan/missing-config-warning.patch b/pkgs/tools/security/uniscan/missing-config-warning.patch
new file mode 100644
index 000000000000..3b417baada5f
--- /dev/null
+++ b/pkgs/tools/security/uniscan/missing-config-warning.patch
@@ -0,0 +1,13 @@
+diff --git a/Uniscan/Configure.pm b/Uniscan/Configure.pm
+index a12bf41..2c27142 100755
+--- a/Uniscan/Configure.pm
++++ b/Uniscan/Configure.pm
+@@ -18,7 +18,7 @@
+ 		my $self = shift;
+ 		my %conf = ( );
+ 		my $C;
+-		open($C, "<", $self->conffile) or die("ERROR: Could not open ". $self->conffile ." for read: $!\n");
++		open($C, "<", $self->conffile) or die("Couldn't find a configuration file in the current directory!\nCopy the example from @out@/share/uniscan/uniscan.conf\n\nERROR: Could not open ". $self->conffile ." for read: $!\n");
+ 		while(<$C>) {
+ 			my $line = $_;
+ 			chomp $line;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942c9368456..5b1169f98818 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16863,6 +16863,10 @@ with pkgs;
 
   uncrustify = callPackage ../development/tools/misc/uncrustify { };
 
+  uniscan = (callPackage ../tools/security/uniscan { }).uniscan;
+
+  uniscan-gui = (callPackage ../tools/security/uniscan { }).uniscan-gui;
+
   universal-ctags = callPackage ../development/tools/misc/universal-ctags { };
 
   unused = callPackage ../development/tools/misc/unused { };
