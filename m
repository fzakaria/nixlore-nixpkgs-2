From: "Ivan Larkou" <ivan.larkou@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uvm-systemc: init at 1.0beta3
Date: Mon, 30 Nov 2020 14:53:27 +0000
Message-ID: <105455.patch.e8e313ec5a55@nixpkgs.nixlore.dev>
In-Reply-To: <105455@nixpkgs.nixlore.dev>
References: <105455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105455/commits/e8e313ec5a554eca07d3a4a47c0b82925660cc81
X-GitHub-Login: ratatamatata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/uvm-systemc/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/uvm-systemc/default.nix

diff --git a/pkgs/applications/science/electronics/uvm-systemc/default.nix b/pkgs/applications/science/electronics/uvm-systemc/default.nix
new file mode 100644
index 000000000000..acae1833d3ca
--- /dev/null
+++ b/pkgs/applications/science/electronics/uvm-systemc/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchurl, systemc, coreutils}:
+
+stdenv.mkDerivation rec {
+  name = "uvm-systemc";
+  version = "1.0-beta3";
+
+  src = fetchurl {
+    url    = "https://www.accellera.org/images/downloads/drafts-review/uvm-systemc-10-beta3tar.gz"; #typo
+    sha256 = "0h8hf2wvdc74ypm3jjh12nbr6cxrv5q68x3ixl35p993ldw7s6w0";
+  };
+
+  enableParallelBuilding = true;
+  buildInputs = [ systemc ];
+  nativeBuildInputs = [ ];
+
+  meta = with stdenv.lib; {
+    description = "New standard to develop structured verification environments following the Universal Verification Methodology (UVM)";
+    homepage    = "https://www.accellera.org/activities/working-groups/systemc-verification";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ ratatamatata ];
+  };
+
+  unpackPhase = ''
+    tar -xf ${src}
+    cd uvm-systemc-1.0-beta3
+    sed -i 's/systemc-2.3.1/systemc-2.3.3/g' ./configure
+  '';
+
+  SYSTEMC_INCLUDE="${systemc}/include";
+  SYSTEMC_LIBS="${systemc}/lib-linux64";
+  SYSTEMC_HOME="${systemc}";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08def5179c65..825d58e4ed66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28691,4 +28691,6 @@ in
   lc3tools = callPackage ../development/tools/lc3tools {};
 
   systemc = callPackage ../applications/science/electronics/systemc/default.nix {};
+
+  uvm-systemc = callPackage ../applications/science/electronics/uvm-systemc/default.nix {};
 }
