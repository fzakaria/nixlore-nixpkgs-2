From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Applied revision suggestions
Date: Sun, 31 Oct 2021 16:48:56 +0000
Message-ID: <144010.patch.ba4354d54aaa@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/ba4354d54aaaa5eb42023ebb45d8c07c2d2c5228
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfd/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index 9d505331db2b..4cceb17fa9f9 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -4,41 +4,39 @@
 , libpcap
 , fetchFromGitHub
 , boost
-, pkgconfig
+, pkg-config
 , openssl
 , doxygen
 , wafHook
 , systemd
 , python3
 , python3Packages
-, withSystemd ? true
+, websocketpp
+, withSystemd ? stdenv.isLinux
 , withWebSocket ? true
 }:
 let
-  pname = "nfd";
-  version = "0.7.1";
   pythonPackages = p: with p; [ sphinx ];
 in
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation rec {
+  pname = "nfd";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "named-data";
     repo = lib.toUpper pname;
     rev = "${lib.toUpper pname}-${version}";
     sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
-    fetchSubmodules = withWebSocket;
   };
 
-  nativeBuildInputs = [ wafHook doxygen pkgconfig python3 python3Packages.sphinx ];
-  buildInputs = [ libpcap boost openssl ndn-cxx ] ++ lib.optional withSystemd systemd;
+  nativeBuildInputs = [ wafHook doxygen pkg-config (python3.withPackages pythonPackages) ];
+  buildInputs = [ libpcap boost openssl ndn-cxx ] ++ lib.optional withSystemd systemd ++ lib.optional withSystemd websocketpp;
 
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
   ] ++ lib.optional (!withWebSocket) "--without-websocket";
 
-  outputs = [ "out" "dev" ];
   meta = with lib; {
     homepage = "http://named-data.net/";
     description = "Named Data Neworking (NDN) Forwarding Daemon";
