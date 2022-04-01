From: "Felix Tenley" <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glsl-language-server: init at 0.3.7
Date: Fri, 01 Apr 2022 09:56:08 +0000
Message-ID: <166796.patch.e03c66c1ab44@nixpkgs.nixlore.dev>
In-Reply-To: <166796@nixpkgs.nixlore.dev>
References: <166796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166796/commits/e03c66c1ab447e03301a51b1d8b3a543658dacd0
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/glsl-language-server/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/tools/glsl-language-server/default.nix

diff --git a/pkgs/development/tools/glsl-language-server/default.nix b/pkgs/development/tools/glsl-language-server/default.nix
new file mode 100644
index 000000000000..27e506f922e2
--- /dev/null
+++ b/pkgs/development/tools/glsl-language-server/default.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, cmake, ninja, cli11, fmt, nlohmann_json, glslang
+, python3 }:
+
+let
+  cesanta_mongoose_6 = rec {
+    pname = "cesanta-mongoose";
+    version = "6.18";
+
+    src = fetchFromGitHub {
+      owner = "cesanta";
+      repo = "mongoose";
+      rev = version;
+      sha256 = "sha256-7r8/Z27sfs6gHTHYLoGvdNU/zG9LeLDLjyiSfPaF9VI=";
+    };
+  };
+in stdenv.mkDerivation rec {
+  pname = "glsl-language-server";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "svenstaro";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-6gXHkCHulPydxQYMCx28HaZfkha36IwfOBuAfMLCW9c=";
+  };
+
+  nativeBuildInputs = [ cmake ninja python3 ];
+
+  preConfigure = ''
+    mkdir -p externals
+    ln -s ${cli11} externals/CLI11
+    ln -s ${fmt.src} externals/fmt
+    ln -s ${nlohmann_json.src} externals/json
+    ln -s ${glslang.src} externals/glslang
+    ln -s ${cesanta_mongoose_6.src} externals/mongoose
+  '';
+
+  meta = with lib; {
+    description = "Language server implementation for GLSL";
+    homepage = "https://github.com/svenstaro/glsl-language-server";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index beb691016b65..f171639edf69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12714,6 +12714,8 @@ with pkgs;
 
   glslang = callPackage ../development/compilers/glslang { };
 
+  glsl-language-server = callPackage ../development/tools/glsl-language-server { };
+
   go_1_16 = callPackage ../development/compilers/go/1.16.nix ({
     inherit (darwin.apple_sdk.frameworks) Security Foundation;
   } // lib.optionalAttrs (stdenv.cc.isGNU && stdenv.isAarch64) {
