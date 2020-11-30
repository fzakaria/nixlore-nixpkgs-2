From: "Ivan Larkou" <ivan.larkou@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemc-verification: init at 2.0.1
Date: Mon, 30 Nov 2020 14:53:28 +0000
Message-ID: <105455.patch.acddd92104f8@nixpkgs.nixlore.dev>
In-Reply-To: <105455@nixpkgs.nixlore.dev>
References: <105455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105455/commits/acddd92104f8e7e6cf69324fc6c44c3a983e07d1
X-GitHub-Login: ratatamatata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemc-verification/default.nix          | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/systemc-verification/default.nix

diff --git a/pkgs/applications/science/electronics/systemc-verification/default.nix b/pkgs/applications/science/electronics/systemc-verification/default.nix
new file mode 100644
index 000000000000..a2cf08f0a64a
--- /dev/null
+++ b/pkgs/applications/science/electronics/systemc-verification/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, systemc, coreutils}:
+
+stdenv.mkDerivation rec {
+  name = "systemc-verification";
+  version = "2.0.1";
+
+  src = fetchurl {
+    url    = "https://www.accellera.org/images/downloads/standards/systemc/scv-${version}.tar.gz"; #typo
+    sha256 = "7bd1c4037f3c108d02f45cae003d112efdb788d469cb029fada247d330ca4881";
+  };
+
+  enableParallelBuilding = true;
+  buildInputs = [ systemc ];
+  nativeBuildInputs = [ ];
+
+  meta = with stdenv.lib; {
+    description = "Provides a common set of APIs that are used as a basis to verification activities with SystemC";
+    homepage    = "https://www.accellera.org/activities/working-groups/systemc-verification";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ ratatamatata ];
+  };
+
+  configurePhase = ''
+    ./configure --with-systemc=${systemc} --prefix=$out
+  '';
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 825d58e4ed66..e63958673506 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28692,5 +28692,7 @@ in
 
   systemc = callPackage ../applications/science/electronics/systemc/default.nix {};
 
+  systemc-verification = callPackage ../applications/science/electronics/systemc-verification/default.nix {};
+
   uvm-systemc = callPackage ../applications/science/electronics/uvm-systemc/default.nix {};
 }
