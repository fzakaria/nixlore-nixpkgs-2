From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Remove unused dependencies and add tests
Date: Sun, 31 Oct 2021 17:19:44 +0000
Message-ID: <144012.patch.be2d8a8fbc3e@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012/commits/be2d8a8fbc3ec7f3bb913bd0838e7add6d9681c7
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ndn-tools/default.nix | 25 +++++++++------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
index 66f3d06652fe..aba56490558a 100644
--- a/pkgs/tools/networking/ndn-tools/default.nix
+++ b/pkgs/tools/networking/ndn-tools/default.nix
@@ -1,17 +1,15 @@
 { lib
 , stdenv
+, boost
+, fetchFromGitHub
+, libpcap
 , ndn-cxx
 , openssl
-, doxygen
-, boost
-, sqlite
 , pkg-config
-, python3
-, python3Packages
+, sphinx
 , wafHook
-, libpcap
-, fetchFromGitHub
 }:
+
 stdenv.mkDerivation rec {
   pname = "ndn-tools";
   version = "0.7.1";
@@ -19,23 +17,22 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "named-data";
     repo = pname;
-    rev = "${pname}-${version}";
+    rev = "ndn-tools-${version}";
     sha256 = "1q2d0v8srqjbvigr570qw6ia0d9f88aj26ccyxkzjjwwqdx3y4fy";
   };
 
-  nativeBuildInputs = [ pkg-config wafHook doxygen python3 python3Packages.sphinx ];
-  buildInputs = [ ndn-cxx boost libpcap openssl ];
+  nativeBuildInputs = [ pkg-config sphinx wafHook ];
+  buildInputs = [ libpcap ndn-cxx openssl ];
 
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
-    # "--with-tests"
+    "--with-tests"
   ];
 
-  # Upstream's tests don't all pass!
-  doCheck = false;
+  doCheck = true;
   checkPhase = ''
-    LD_LIBRARY_PATH=build/ build/unit-tests
+    build/unit-tests
   '';
 
   meta = with lib; {
