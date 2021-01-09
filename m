From: "storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clpm: init at 0.3.5
Date: Sat, 09 Jan 2021 12:02:59 +0000
Message-ID: <108849.patch.a64068eeb058@nixpkgs.nixlore.dev>
In-Reply-To: <108849@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849/commits/a64068eeb058727f66132fa65c50bc7c8870f887
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add clpm (common lisp package manager).
---
 pkgs/development/tools/clpm/default.nix | 48 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/tools/clpm/default.nix

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
new file mode 100644
index 000000000000..1fe07be3731a
--- /dev/null
+++ b/pkgs/development/tools/clpm/default.nix
@@ -0,0 +1,48 @@
+{ stdenv
+, fetchgit
+, wrapLisp
+, sbcl
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clpm";
+  version = "0.3.5";
+
+  src = fetchgit {
+    rev = "v${version}";
+    url = "https://gitlab.common-lisp.net/clpm/clpm";
+    sha256 = "0jivnnp3z148yf4c2nzzr5whz76w5kjhsb97z2vs5maiwf79y2if";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    (wrapLisp sbcl)
+    openssl
+  ];
+
+  libssl = openssl.out;
+
+  buildPhase = ''
+    # Libs are copied working directory to avoid error when build script tries to deploy them
+    cp $libssl/lib/libcrypto.so.* .
+    cp $libssl/lib/libssl.so.* .
+
+    common-lisp.sh --script scripts/build.lisp
+  '';
+
+  installPhase = ''
+    INSTALL_ROOT=$out sh install.sh
+  '';
+
+  # fixupPhase results in fatal error in SBCL, `Can't find sbcl.core`
+  dontFixup = true;
+
+  meta = with stdenv.lib; {
+    description = "Common Lisp Package Manager";
+    homepage = "https://www.clpm.dev/";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.petterstorvik ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd36c1a58759..5185926ab33e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11436,6 +11436,8 @@ in
 
   cloudfoundry-cli = callPackage ../development/tools/cloudfoundry-cli { };
 
+  clpm = callPackage ../development/tools/clpm {};
+
   coan = callPackage ../development/tools/analysis/coan { };
 
   compile-daemon = callPackage ../development/tools/compile-daemon { };
