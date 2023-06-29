From: "Edgar B" <39066502+Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cmakerc: init at 2.0.1
Date: Thu, 29 Jun 2023 14:15:11 +0000
Message-ID: <240543.patch.cabcb1ff6192@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543/commits/cabcb1ff6192c3ec4d1db27f24d119e01051c270
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/cmakerc/default.nix | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/cmakerc/default.nix

diff --git a/pkgs/development/libraries/cmakerc/default.nix b/pkgs/development/libraries/cmakerc/default.nix
new file mode 100644
index 000000000000..7d1209e3b4b3
--- /dev/null
+++ b/pkgs/development/libraries/cmakerc/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+,
+}:
+stdenv.mkDerivation rec {
+  pname = "cmrc";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "vector-of-bool";
+    repo = "cmrc";
+    rev = version;
+    hash = "sha256-++16WAs2K9BKk8384yaSI/YD1CdtdyXVBIjGhqi4JIk=";
+  };
+
+  installPhase = ''
+    dir=$out/share/cmakerc
+    mkdir -p $dir
+    mv CMakeRC.cmake $dir/cmakerc-config.cmake
+  '';
+
+  meta = with lib; {
+    description = "A Resource Compiler in a Single CMake Script";
+    homepage = "https://github.com/vector-of-bool/cmrc";
+    license = licenses.mit;
+    maintainers = with maintainers; [ guekka ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1815f8dfa6cc..b9a0bf9e70fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -477,6 +477,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
+  cmakerc = callPackage ../development/libraries/cmakerc { };
+
   cmark = callPackage ../development/libraries/cmark { };
 
   cmark-gfm = callPackage ../development/libraries/cmark-gfm { };
