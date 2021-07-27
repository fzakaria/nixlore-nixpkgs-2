From: "Vladimir Korolev" <balodja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rpclib: init at 2.3.0
Date: Tue, 27 Jul 2021 21:52:35 +0000
Message-ID: <131741.patch.2772f60f0faa@nixpkgs.nixlore.dev>
In-Reply-To: <131741@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741/commits/2772f60f0faa73fe0f81737b4f13be083c583b76
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rpclib/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/rpclib/default.nix

diff --git a/pkgs/development/libraries/rpclib/default.nix b/pkgs/development/libraries/rpclib/default.nix
new file mode 100644
index 000000000000..ddb0ccdac29d
--- /dev/null
+++ b/pkgs/development/libraries/rpclib/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+stdenv.mkDerivation rec {
+  pname = "rpclib";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rpclib";
+    repo = "rpclib";
+    rev = "v${version}";
+    sha256 = "0dlbkl47zd2fkxwbn93w51wmvfr8ssp4zribn5wi4cpiky44a4g9";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "RPC library for C++, providing both a client and server implementation";
+    homepage = "https://github.com/rpclib/rpclib/";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ balodja ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75dc83b72562..ba8518ae91ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17284,6 +17284,8 @@ in
 
   ronn = callPackage ../development/tools/ronn { };
 
+  rpclib = callPackage ../development/libraries/rpclib { };
+
   rshell = python3.pkgs.callPackage ../development/tools/rshell { };
 
   rttr = callPackage ../development/libraries/rttr { };
