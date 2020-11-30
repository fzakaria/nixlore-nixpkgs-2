From: "Ivan Larkou" <ivan.larkou@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemc: init at 2.3.3
Date: Mon, 30 Nov 2020 14:53:26 +0000
Message-ID: <105455.patch.fff9d6e6e6b5@nixpkgs.nixlore.dev>
In-Reply-To: <105455@nixpkgs.nixlore.dev>
References: <105455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105455/commits/fff9d6e6e6b5cc58b2e08e2b27bb404ede748a39
X-GitHub-Login: ratatamatata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../science/electronics/systemc/default.nix   | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/systemc/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1967e7bee86f..acebab4d4f78 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10052,4 +10052,10 @@
     github = "zupo";
     githubId = 311580;
   };
+  alittlebitfour = {
+    name = "Ivan Larkou";
+    email = "ivan.larkou@outlook.com";
+    github = "ratatamatata";
+    githubId = 9656150;
+  };
 }
diff --git a/pkgs/applications/science/electronics/systemc/default.nix b/pkgs/applications/science/electronics/systemc/default.nix
new file mode 100644
index 000000000000..15c32e2e5649
--- /dev/null
+++ b/pkgs/applications/science/electronics/systemc/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchurl}:
+
+stdenv.mkDerivation rec {
+  pname = "systemc";
+  version = "2.3.3";
+
+  src = fetchurl {
+    url    = "https://www.accellera.org/images/downloads/standards/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "5781b9a351e5afedabc37d145e5f7edec08f3fd5de00ffeb8fa1f3086b1f7b3f";
+  };
+
+  enableParallelBuilding = true;
+  buildInputs = [];
+  nativeBuildInputs = [];
+
+  meta = with lib; {
+    description = "Set of C++ classes and macros which provide an event-driven simulation interface. ";
+    homepage    = "https://www.accellera.org/activities/working-groups/systemc-language";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with stdenv.lib.maintainers; [ ratatamatata ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0af82b8b145..08def5179c65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28689,4 +28689,6 @@ in
   psftools = callPackage ../os-specific/linux/psftools {};
 
   lc3tools = callPackage ../development/tools/lc3tools {};
+
+  systemc = callPackage ../applications/science/electronics/systemc/default.nix {};
 }
