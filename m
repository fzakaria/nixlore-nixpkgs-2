From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perccli: init at 7.1910.00
Date: Thu, 16 Jun 2022 15:47:53 +0000
Message-ID: <177896.patch.8290d2f8b881@nixpkgs.nixlore.dev>
In-Reply-To: <177896@nixpkgs.nixlore.dev>
References: <177896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177896/commits/8290d2f8b88109379d31fd76456598454db38f2a
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/perccli/default.nix | 37 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/misc/perccli/default.nix

diff --git a/pkgs/tools/misc/perccli/default.nix b/pkgs/tools/misc/perccli/default.nix
new file mode 100644
index 000000000000..517fffead533
--- /dev/null
+++ b/pkgs/tools/misc/perccli/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, rpmextract
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "perccli";
+  version = "7.1910.00";
+
+  src = fetchurl {
+    url = "https://dl.dell.com/FOLDER07815522M/1/PERCCLI_${version}_A12_Linux.tar.gz";
+    sha256 = "sha256-Gt/kr5schR/IzFmnhXO57gjZpOJ9NSnPX/Sj7zo8Qjk=";
+    # Dell seems to block "uncommon" user-agents, such as Nixpkgs's custom one.
+    # Sending no user-agent at all seems to be fine though.
+    curlOptsList = [ "--user-agent" "" ];
+  };
+
+  nativeBuildInputs = [ rpmextract ];
+
+  buildCommand = ''
+    tar xf $src
+    rpmextract PERCCLI_*_Linux/perccli-*.noarch.rpm
+    install -D ./opt/MegaRAID/perccli/perccli64 $out/bin/perccli64
+    ln -s perccli64 $out/bin/perccli
+
+    # Not needed because the binary is statically linked
+    #eval fixupPhase
+  '';
+
+  meta = with lib; {
+    description = "Perccli Support for PERC RAID controllers";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ panicgh ];
+    platforms = with platforms; intersectLists x86_64 linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b946c253ce79..20e3bcfcd317 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9531,6 +9531,8 @@ with pkgs;
 
   pell = callPackage ../applications/misc/pell { };
 
+  perccli = callPackage ../tools/misc/perccli { };
+
   perceptualdiff = callPackage ../tools/graphics/perceptualdiff { };
 
   percona-xtrabackup = percona-xtrabackup_8_0;
