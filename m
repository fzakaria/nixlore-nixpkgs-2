From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ndn-tools: init at version 0.7.1
Date: Sun, 31 Oct 2021 17:19:37 +0000
Message-ID: <144012.patch.6d00dc6e73a9@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012/commits/6d00dc6e73a9e9d479722d7423c065551db6c078
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add ndn-tools derivation
- Link derivation as top-level package
---
 pkgs/tools/networking/ndn-tools/default.nix | 53 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/networking/ndn-tools/default.nix

diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
new file mode 100644
index 000000000000..e8511b3b701b
--- /dev/null
+++ b/pkgs/tools/networking/ndn-tools/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, ndn-cxx
+, openssl
+, doxygen
+, boost
+, sqlite
+, pkgconfig
+, python3
+, python3Packages
+, wafHook
+, libpcap
+, fetchFromGitHub
+}:
+let
+  pname = "ndn-tools";
+  version = "0.7.1";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = pname;
+    rev = "${pname}-${version}";
+    sha256 = "1q2d0v8srqjbvigr570qw6ia0d9f88aj26ccyxkzjjwwqdx3y4fy";
+  };
+
+  nativeBuildInputs = [ pkgconfig wafHook doxygen python3 python3Packages.sphinx ];
+  buildInputs = [ ndn-cxx boost libpcap openssl ];
+
+  wafConfigureFlags = [
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+    # "--with-tests"
+  ];
+
+  # Upstream's tests don't all pass!
+  doCheck = false;
+  checkPhase = ''
+    LD_LIBRARY_PATH=build/ build/unit-tests
+  '';
+
+  # outputs = [ "dev" "out" ];
+
+  meta = with lib; {
+    homepage = "http://named-data.net/";
+    description = "Named Data Neworking (NDN) Essential Tools";
+    license = licenses.lgpl3;
+    platforms = lib.platforms.unix;
+    maintainers = with maintainers; [ bertof ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad1989336f6e..2abe84ca0cde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15706,6 +15706,8 @@ with pkgs;
 
   ndn-cxx = callPackage ../development/libraries/ndn-cxx { };
 
+  ndn-tools = callPackage ../tools/networking/ndn-tools { };
+
   cddlib = callPackage ../development/libraries/cddlib {};
 
   cdk = callPackage ../development/libraries/cdk {};
