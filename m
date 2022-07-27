From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tango-controls: init at 9.3.5
Date: Wed, 27 Jul 2022 08:04:50 +0000
Message-ID: <183077.patch.bf1ec7e91288@nixpkgs.nixlore.dev>
In-Reply-To: <183077@nixpkgs.nixlore.dev>
References: <183077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183077/commits/bf1ec7e91288ed9fff0adfef6d52091a9939b6ed
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../engineering/tango-controls/default.nix    | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/applications/science/engineering/tango-controls/default.nix

diff --git a/pkgs/applications/science/engineering/tango-controls/default.nix b/pkgs/applications/science/engineering/tango-controls/default.nix
new file mode 100644
index 000000000000..9a27bb18d160
--- /dev/null
+++ b/pkgs/applications/science/engineering/tango-controls/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, fetchurl, pkg-config, python3, openjdk8, zlib, zeromq, cppzmq, mariadb-connector-c, lib }:
+let
+  omniorb_4_2 = stdenv.mkDerivation rec {
+    pname = "omniorb";
+    version = "4.2.5";
+
+    src = fetchurl {
+      url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${version}/omniORB-${version}.tar.bz2";
+      sha256 = "1fvkw3pn9i2312n4k3d4s7892m91jynl8g1v2z0j8k1gzfczjp7h";
+    };
+
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ python3 ];
+
+    enableParallelBuilding = true;
+    hardeningDisable = [ "format" ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "tango";
+  version = "9.3.5";
+
+  src = fetchurl {
+    url = "https://gitlab.com/api/v4/projects/24125890/packages/generic/TangoSourceDistribution/${version}/${pname}-${version}.tar.gz";
+    sha256 = "1i59023gqm6sk000520y4kamfnfa8xqy9xwsnz5ch22nflgqn9px";
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zlib omniorb_4_2 zeromq cppzmq ];
+
+  configureFlags = [
+    "--enable-java=yes"
+    "--enable-dbserver=yes"
+    "--with-java=${openjdk8}/bin/java"
+    "--with-mysqlclient-lib=${mariadb-connector-c}/lib/mariadb/"
+    "--with-mysqlclient-include=${mariadb-connector-c.dev}/include/mariadb"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/sql
+    for fn in cppserver/database/*sql; do
+      sed -e "s#^source #source $out/share/sql/#" "$fn" > $out/share/sql/$(basename "$fn")
+    done
+  '';
+
+  meta = with lib; {
+    description = "A free open source device-oriented controls toolkit for controlling any kind of hardware or software and building SCADA systems.";
+    homepage = "https://www.tango-controls.org/";
+    mainProgram = "tango";
+    license = with licenses; [ gpl3Only lgpl3Only ];
+    maintainers = [ maintainers.pmiddend ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaf2fe0d66c9..6d225a160699 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5753,6 +5753,8 @@ with pkgs;
 
   schleuder-cli = callPackage ../tools/security/schleuder/cli { };
 
+  tango-controls = callPackage ../applications/science/engineering/tango-controls { };
+
   tealdeer = callPackage ../tools/misc/tealdeer {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
