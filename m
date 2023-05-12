From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openpgm: init at 5.3.128
Date: Fri, 12 May 2023 03:52:48 +0000
Message-ID: <231403.patch.e957236ffdcc@nixpkgs.nixlore.dev>
In-Reply-To: <231403@nixpkgs.nixlore.dev>
References: <231403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231403/commits/e957236ffdcc6d8fcd849d416f53b773d9c1bcf6
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openpgm/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/openpgm/default.nix

diff --git a/pkgs/development/libraries/openpgm/default.nix b/pkgs/development/libraries/openpgm/default.nix
new file mode 100644
index 000000000000..b9ca90cf54ea
--- /dev/null
+++ b/pkgs/development/libraries/openpgm/default.nix
@@ -0,0 +1,45 @@
+{ autoconf
+, automake
+, fetchFromGitHub
+, lib
+, libtool
+, perl
+, pkg-config
+, python3
+, stdenv
+}:
+
+stdenv.mkDerivation {
+  pname = "openpgm";
+  version = "5.3.128";
+
+  src = fetchFromGitHub {
+    owner = "steve-o";
+    repo = "openpgm";
+    rev = "release-5-3-128";
+    sha256 = "sha256-jBIKUjMjcrFMNLpvbJo0Ym0IuvN6JQpmGfRalTrf3E4=";
+  };
+
+  nativeBuildInputs = [ autoconf automake libtool perl pkg-config python3 ];
+
+  preConfigure = ''
+    cd openpgm/pgm
+
+    # The 5.3.128 release doesn't contain an openpgm-5.3.pc.in file. It still
+    # incorrectly contains an openpgm-5.2.pc.in file.  Just renaming the file
+    # works.
+    #
+    # This can probably be removed when updating to the next version.
+    cp openpgm-5.2.pc.in openpgm-5.3.pc.in
+
+    ./bootstrap.sh
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.freshports.org/net/openpgm/";
+    description = "Implementation of the Pragmatic General Multicast (PGM, RFC3208)";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.all;
+    maintainers = teams.bitnomial.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e83d21d8ccaf..1fc2ed1c21bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23163,6 +23163,8 @@ with pkgs;
 
   openpa = callPackage ../development/libraries/openpa { };
 
+  openpgm = callPackage ../development/libraries/openpgm { };
+
   openpgp-card-tools = callPackage ../tools/security/openpgp-card-tools {
     inherit (darwin.apple_sdk.frameworks) PCSC;
   };
