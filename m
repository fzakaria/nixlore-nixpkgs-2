From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concurrentqueue: init at 1.0.2.
Date: Thu, 21 Jan 2021 11:33:14 +0000
Message-ID: <110319.patch.84fda41a04ff@nixpkgs.nixlore.dev>
In-Reply-To: <110319@nixpkgs.nixlore.dev>
References: <110319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110319/commits/84fda41a04ff8f03fb52b3d83ac4007128a02ce8
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/concurrentqueue/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/concurrentqueue/default.nix

diff --git a/pkgs/development/libraries/concurrentqueue/default.nix b/pkgs/development/libraries/concurrentqueue/default.nix
new file mode 100644
index 000000000000..23dcd588caaf
--- /dev/null
+++ b/pkgs/development/libraries/concurrentqueue/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "concurrentqueue";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cameron314";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1wj5i2yvdapbmpjmn0pyk2c9v03194zckxa6n5g9havqlsby78gs";
+  };
+
+  # The makefile uses relative paths so setting makefile or makeFlags doesn't work.
+  preBuild = ''
+    cd build
+  '';
+
+  #_FORTIFY_SOURCE requires compiling with optimization (-O)
+  NIX_CFLAGS_COMPILE = "-O";
+
+  checkPhase = ''
+    bin/unittests
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{lib,include}
+    cp bin/libtbb.a $out/lib
+    cp ../*.h $out/include
+  '';
+
+  meta = with lib; {
+    description =
+      "A fast multi-producer, multi-consumer lock-free concurrent queue for C++11";
+    homepage = "https://github.com/cameron314/concurrentqueue";
+    license = licenses.bsd3;
+    maintainers = [ teams.deshaw.members ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ecb5d9dd090..26c1b73c4c98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1880,6 +1880,8 @@ in
 
   compactor = callPackage ../applications/networking/compactor { };
 
+  concurrentqueue = callPackage ../development/libraries/concurrentqueue { };
+
   consul = callPackage ../servers/consul { };
 
   consul-alerts = callPackage ../servers/monitoring/consul-alerts { };
