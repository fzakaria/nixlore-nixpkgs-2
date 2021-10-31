From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nfd: init at version 0.7.1
Date: Sun, 31 Oct 2021 16:48:55 +0000
Message-ID: <144010.patch.0b0f2ab08c0e@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010/commits/0b0f2ab08c0ee4dbaa17860c9251630ee3247fff
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add NFD derivation
- Link NFD derivation as a top-level package
---
 pkgs/servers/nfd/default.nix    | 49 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/servers/nfd/default.nix

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
new file mode 100644
index 000000000000..9d505331db2b
--- /dev/null
+++ b/pkgs/servers/nfd/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, ndn-cxx
+, libpcap
+, fetchFromGitHub
+, boost
+, pkgconfig
+, openssl
+, doxygen
+, wafHook
+, systemd
+, python3
+, python3Packages
+, withSystemd ? true
+, withWebSocket ? true
+}:
+let
+  pname = "nfd";
+  version = "0.7.1";
+  pythonPackages = p: with p; [ sphinx ];
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "named-data";
+    repo = lib.toUpper pname;
+    rev = "${lib.toUpper pname}-${version}";
+    sha256 = "1l9bchj8c68r6qw4vr1kc96jgxl0vpqa2vjkvy1xmhz92sivr6gi";
+    fetchSubmodules = withWebSocket;
+  };
+
+  nativeBuildInputs = [ wafHook doxygen pkgconfig python3 python3Packages.sphinx ];
+  buildInputs = [ libpcap boost openssl ndn-cxx ] ++ lib.optional withSystemd systemd;
+
+  wafConfigureFlags = [
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
+  ] ++ lib.optional (!withWebSocket) "--without-websocket";
+
+  outputs = [ "out" "dev" ];
+  meta = with lib; {
+    homepage = "http://named-data.net/";
+    description = "Named Data Neworking (NDN) Forwarding Daemon";
+    license = licenses.gpl3;
+    platforms = lib.platforms.unix;
+    maintainers = [ maintainers.bertof ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d245531054d..bc99b80f2dad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15725,6 +15725,8 @@ with pkgs;
 
   ndn-tools = callPackage ../tools/networking/ndn-tools { };
 
+  nfd = callPackage ../servers/nfd { };
+
   cddlib = callPackage ../development/libraries/cddlib {};
 
   cdk = callPackage ../development/libraries/cdk {};
