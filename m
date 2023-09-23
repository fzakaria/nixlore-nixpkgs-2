From: "Legion Orsetti" <avis@queereen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyalog: init at 18.2.45405
Date: Sat, 23 Sep 2023 12:49:53 +0000
Message-ID: <256891.patch.889f7a211c57@nixpkgs.nixlore.dev>
In-Reply-To: <256891@nixpkgs.nixlore.dev>
References: <256891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256891/commits/889f7a211c5738520f6e56a77c41617341d04128
X-GitHub-Login: fwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                   |  6 ++++
 maintainers/maintainer-list.nix    |  8 +++++
 pkgs/by-name/dy/dyalog/package.nix | 55 ++++++++++++++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/dy/dyalog/package.nix

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 02b89b00f3d0..5e8d8ab5d05e 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -390,6 +390,12 @@ in mkLicense lset) ({
     fullName = "Detection Rule License 1.0";
   };
 
+  dyalog = {
+    fullName = "DYALOG LIMITED SOFTWARE LICENSE AGREEMENT";
+    url = "https://www.dyalog.com/uploads/documents/Developer_Software_Licence.pdf";
+    free = false;
+  };
+
   eapl = {
     fullName = "EPSON AVASYS PUBLIC LICENSE";
     url = "https://avasys.jp/hp/menu000000700/hpg000000603.htm";
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9f4e4aaa9771..c1898d5efde3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6012,6 +6012,14 @@
     githubId = 12715461;
     name = "Anders Bo Rasmussen";
   };
+  fwam = {
+    github = "fwam";
+    githubId = 113541944;
+    name = "Legion Orsetti";
+    keys = [{
+      fingerprint = "3822 20B8 57ED 0602 3786  8A7A 18E1 AE22 D704 B4FC";
+    }];
+  };
   fwc = {
     github = "fwc";
     githubId = 29337229;
diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
new file mode 100644
index 000000000000..815d6071e9a8
--- /dev/null
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -0,0 +1,55 @@
+{ pkgs, stdenv, lib, fetchurl, dpkg, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "dyalog";
+  version = "18.2.45405";
+
+  src = fetchurl {
+    url = "https://download.dyalog.com/download.php?file=${lib.versions.majorMinor version}/linux_64_${version}_unicode.x86_64.deb";
+    sha256 = "sha256-pA/WGTA6YvwG4MgqbiPBLKSKPtLGQM7BzK6Bmyz5pmM=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = with pkgs; [
+    alsa-lib
+    nspr
+    ncurses5
+    nss
+    gtk2
+    gtk3
+    unixODBC
+    xorg.libXdamage
+    xorg.libXtst
+    xorg.libXv
+    xorg.libXScrnSaver
+  ];
+
+  unpackPhase = ''
+    ${dpkg}/bin/dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/opt $out/usr $out/bin
+
+    cp -a usr/share/* $out/share
+    cp -a opt/* $out/opt
+
+    ln -s $out/opt/mdyalog/${lib.versions.majorMinor version}/64/unicode/dyalog $out/bin/dyalog
+    ln -s $out/opt/mdyalog/${lib.versions.majorMinor version}/64/unicode/mapl $out/bin/mapl
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.dyalog.com/";
+    description= "Dyalog APL interpreter";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ fwam ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.dyalog;
+  };
+}
