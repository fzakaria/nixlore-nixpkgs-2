From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] evpath: init at 4.5.0
Date: Sat, 07 May 2022 09:39:02 +0000
Message-ID: <171934.patch.87aaea81108a@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/87aaea81108a6e0bb89ae0525d5a8a64be872333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/evpath/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/libraries/evpath/default.nix

diff --git a/pkgs/development/libraries/evpath/default.nix b/pkgs/development/libraries/evpath/default.nix
new file mode 100644
index 000000000000..36201b101407
--- /dev/null
+++ b/pkgs/development/libraries/evpath/default.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, perl
+, pkg-config
+, atl
+, ffs
+, dill
+}:
+
+stdenv.mkDerivation rec {
+  pname = "evpath";
+  version = "4.5.0";
+
+  src = fetchFromGitHub {
+    owner = "GTkorvo";
+    repo = "evpath";
+    rev = "v${version}";
+    sha256 = "vx6H7u0bezxSr+QoX1JueFgVSh7uL93jFzFLfsv9ufw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    dill
+  ];
+
+  propagatedBuildInputs = [
+    atl
+    ffs
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+
+    # Does not handle absolute paths
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  meta = with lib; {
+    description = "Event transport middleware layer";
+    homepage = "https://github.com/GTkorvo/evpath";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bca12cf347f0..470fcd3c075c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17076,6 +17076,8 @@ with pkgs;
 
   eventlog = callPackage ../development/libraries/eventlog { };
 
+  evpath = callPackage ../development/libraries/evpath { };
+
   faac = callPackage ../development/libraries/faac { };
 
   faad2 = callPackage ../development/libraries/faad2 { };
