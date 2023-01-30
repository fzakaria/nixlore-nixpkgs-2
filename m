From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tongsuo: init at 8.3.2
Date: Mon, 30 Jan 2023 02:46:52 +0000
Message-ID: <213494.patch.bd3e51ebb596@nixpkgs.nixlore.dev>
In-Reply-To: <213494@nixpkgs.nixlore.dev>
References: <213494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213494/commits/bd3e51ebb5965698b4b3ba7f91bc2139bc090037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/tongsuo/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/tongsuo/default.nix

diff --git a/pkgs/development/libraries/tongsuo/default.nix b/pkgs/development/libraries/tongsuo/default.nix
new file mode 100644
index 000000000000..00839c3dda16
--- /dev/null
+++ b/pkgs/development/libraries/tongsuo/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, perl }:
+
+stdenv.mkDerivation rec {
+  pname = "tongsuo";
+  version = "8.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Tongsuo-Project";
+    repo = "Tongsuo";
+    rev = version;
+    sha256 = "sha256-sUAhDBGEBbWdS3B+bKx+CFYgOcwsO97j/LpU9q68QIg=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ perl ];
+
+  configureScript = "sh config";
+
+  meta = with lib; {
+    description = "A Modern Cryptographic Primitives and Protocols Library";
+    homepage = "https://www.tongsuo.net";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ candyc1oud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a298bb91ad2..f67a5d3d05bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23384,6 +23384,8 @@ with pkgs;
 
   tomlplusplus = callPackage ../development/libraries/tomlplusplus { };
 
+  tongsuo = callPackage ../development/libraries/tongsuo { };
+
   tokyocabinet = callPackage ../development/libraries/tokyo-cabinet { };
 
   tokyotyrant = callPackage ../development/libraries/tokyo-tyrant { };
