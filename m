From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stderred: init at unstable-2021-04-28
Date: Wed, 17 Nov 2021 08:40:09 +0000
Message-ID: <146357.patch.ac7c07e09aa6@nixpkgs.nixlore.dev>
In-Reply-To: <146357@nixpkgs.nixlore.dev>
References: <146357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146357/commits/ac7c07e09aa6047915973d9462e45f653f0967ed
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't seen a release in forever (2012)
so let's just go with unstable

Fixes https://github.com/NixOS/nixpkgs/issues/123057
---
 pkgs/development/tools/stderred/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/stderred/default.nix

diff --git a/pkgs/development/tools/stderred/default.nix b/pkgs/development/tools/stderred/default.nix
new file mode 100644
index 000000000000..7f5e63a6275f
--- /dev/null
+++ b/pkgs/development/tools/stderred/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stderred";
+  version = "unstable-2021-04-28";
+
+  src = fetchFromGitHub {
+    owner = "sickill";
+    repo = "stderred";
+    rev = "b2238f7c72afb89ca9aaa2944d7f4db8141057ea";
+    sha256 = "k/EA327AsRHgUYu7QqSF5yzOyO6h5XcE9Uv4l1VcIPI=";
+  };
+
+  sourceRoot = "${src.name}/src";
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "stderr in red.";
+    longDescription = ''
+      stderred hooks on write() and a family of stream functions (fwrite, fprintf, error...) from libc in order to colorize all stderr output that goes to terminal thus making it distinguishable from stdout.
+      Basically it wraps text that goes to file with descriptor "2" with proper ANSI escape codes making text red.
+    '';
+    homepage = "https://github.com/sickill/stderred";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mkg20001 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06b7f496ace6..432e03108520 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9226,6 +9226,8 @@ with pkgs;
 
   sacd = callPackage ../tools/cd-dvd/sacd { };
 
+  stderred = callPackage ../development/tools/stderred { };
+
   safe = callPackage ../tools/security/safe { };
 
   safety-cli = with python3.pkgs; toPythonApplication safety;
