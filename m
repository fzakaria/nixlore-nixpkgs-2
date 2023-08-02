From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liblexbor: init at unstable-2021-12-20
Date: Wed, 02 Aug 2023 07:14:19 +0000
Message-ID: <246726.patch.576fcaa2d793@nixpkgs.nixlore.dev>
In-Reply-To: <246726@nixpkgs.nixlore.dev>
References: <246726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246726/commits/576fcaa2d793928a4dbc6fcd62ce463bea7274a1
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/development/libraries/lexbor/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/libraries/lexbor/default.nix

diff --git a/pkgs/development/libraries/lexbor/default.nix b/pkgs/development/libraries/lexbor/default.nix
new file mode 100644
index 000000000000..fcf70842eb24
--- /dev/null
+++ b/pkgs/development/libraries/lexbor/default.nix
@@ -0,0 +1,40 @@
+{
+  lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liblexbor";
+  version = "unstable-2021-12-20";
+
+  src = fetchFromGitHub {
+    repo = "lexbor";
+    owner = "lexbor";
+    rev = "44db846ef41d33e20557af985af12c82840003a3";
+    sha256 = "sha256-B056Lkv2Nj5STGskW2vbph1KOkvg3f9d7ZAQsuE16uE=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [] ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "-DLEXBOR_BUILD_TESTS=ON"
+    "-DLEXBOR_BUILD_EXAMPLES=ON"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Needed with GCC 12
+    "-Wno-error=address"
+  ];
+
+  meta = with lib; {
+    description = "Lexbor is development of an open source HTML Renderer library";
+    homepage = "https://lexbor.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cafkafk ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59e2717ac0f9..04c7a2ad45cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9228,6 +9228,8 @@ with pkgs;
 
   irrd = callPackage ../servers/misc/irrd { };
 
+  iris-cli = callPackage ../tools/misc/iris-cli { };
+
   ised = callPackage ../tools/misc/ised { };
 
   isl = isl_0_20;
