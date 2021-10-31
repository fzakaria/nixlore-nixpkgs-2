From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Fixed tests and cleanup
Date: Sun, 31 Oct 2021 16:48:58 +0000
Message-ID: <144010.patch.ce4b1ec1bbb7@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/ce4b1ec1bbb7e34e2cb02d5dd0ba844f3bdee7df
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfd/default.nix | 39 ++++++++++++++++++++++--------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index ba3716bfd204..3f9d609b10da 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -1,23 +1,19 @@
 { lib
 , stdenv
-, ndn-cxx
-, libpcap
-, fetchFromGitHub
 , boost
-, pkg-config
+, fetchFromGitHub
+, libpcap
+, ndn-cxx
 , openssl
-, doxygen
-, wafHook
+, pkg-config
+, sphinx
 , systemd
-, python3
-, python3Packages
+, wafHook
 , websocketpp
 , withSystemd ? stdenv.isLinux
 , withWebSocket ? true
 }:
-let
-  pythonPackages = p: with p; [ sphinx ];
-in
+
 stdenv.mkDerivation rec {
   pname = "nfd";
   version = "0.7.1";
@@ -25,19 +21,32 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "named-data";
     repo = lib.toUpper pname;
-    rev = "${lib.toUpper pname}-${version}";
+    rev = "$NFD-${version}";
     sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
-    fetchSubmodules = withWebSocket; # uses websocket++ 0.8.1-hotfix, nixpkgs contains old version 0.8.1
   };
 
-  nativeBuildInputs = [ wafHook doxygen pkg-config (python3.withPackages pythonPackages) ];
-  buildInputs = [ libpcap boost openssl ndn-cxx ] ++ lib.optional withSystemd systemd ++ lib.optional withSystemd websocketpp;
+  nativeBuildInputs = [ pkg-config sphinx wafHook ];
+  buildInputs = [ libpcap ndn-cxx openssl ] ++ lib.optional withSystemd systemd;
+
+  preConfigurePhase =
+    if withWebSocket then ''
+      ln -s ${websocketpp} websocketpp
+    '' else "";
 
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
+    "--with-tests"
   ] ++ lib.optional (!withWebSocket) "--without-websocket";
 
+  doCheck = true;
+  checkPhase = ''
+    build/unit-tests-core
+    # build/unit-tests-daemon # 3 tests fail
+    build/unit-tests-rib
+    build/unit-tests-tools
+  '';
+
   meta = with lib; {
     homepage = "http://named-data.net/";
     description = "Named Data Neworking (NDN) Forwarding Daemon";
