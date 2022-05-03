From: "iko" <ilyakooo0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bchn: init at 24.0.0
Date: Tue, 03 May 2022 06:52:09 +0000
Message-ID: <171360.patch.3a8c5954485e@nixpkgs.nixlore.dev>
In-Reply-To: <171360@nixpkgs.nixlore.dev>
References: <171360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171360/commits/3a8c5954485e6fa13010e70199825e802b261608
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/blockchains/bchn/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bchn/default.nix

diff --git a/pkgs/applications/blockchains/bchn/default.nix b/pkgs/applications/blockchains/bchn/default.nix
new file mode 100644
index 000000000000..fc7f2981f8ec
--- /dev/null
+++ b/pkgs/applications/blockchains/bchn/default.nix
@@ -0,0 +1,41 @@
+{ fetchFromGitLab
+, stdenv
+, boost
+, libevent
+, miniupnpc
+, help2man
+, db62
+, openssl
+, zeromq
+, cmake
+, git
+, python3
+, libsForQt5
+, lib
+}:
+
+stdenv.mkDerivation rec {
+  name = "bchn";
+  version = "24.0.0";
+  src = fetchFromGitLab {
+    owner = "bitcoin-cash-node";
+    repo = "bitcoin-cash-node";
+    rev = "v${version}";
+    sha256 = "sha256-5n7hqyyclj3fSaF3RBW1EQ3fO42n5biFSTvBRr3GN5c=";
+  };
+  buildInputs = [ boost libevent miniupnpc openssl zeromq db62 ];
+  nativeBuildInputs = [ cmake git python3 ];
+
+  # This can probably be supported, but I can't invest time into it right now.
+  cmakeFlags = [ "-DBUILD_BITCOIN_QT=OFF" "-DENABLE_MAN=OFF" ];
+  postConfigure = ''
+    chmod +x config/run_native_cmake.sh src/secp256k1/build_native_gen_context.sh
+  '';
+
+  meta = with lib; {
+    description = "A professional, miner-friendly node that solves practical problems for Bitcoin Cash";
+    homepage = "https://bitcoincashnode.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ilyakooo0 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aca0f5950a7..93e99f149144 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30966,6 +30966,8 @@ with pkgs;
 
   balanceofsatoshis = nodePackages.balanceofsatoshis;
 
+  bchn = callPackage ../applications/blockchains/bchn { };
+
   bitcoin  = libsForQt5.callPackage ../applications/blockchains/bitcoin {
     boost = boost17x;
     miniupnpc = miniupnpc_2;
