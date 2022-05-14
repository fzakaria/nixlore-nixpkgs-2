From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] c-utf8: init at unstable-2022-05-03
Date: Sat, 14 May 2022 11:44:07 +0000
Message-ID: <173007.patch.cf4bf6edd0f0@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/cf4bf6edd0f0db23f65bac440874426eaafbbcc7
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-utf8/default.nix       | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-utf8/default.nix

diff --git a/pkgs/development/libraries/c-util/c-utf8/default.nix b/pkgs/development/libraries/c-util/c-utf8/default.nix
new file mode 100644
index 000000000000..fb3761f1a956
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-utf8/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja, c-stdaux }:
+
+stdenv.mkDerivation rec {
+  pname = "c-utf8";
+  version = "unstable-2022-05-03";
+
+  nativeBuildInputs = [ meson ninja pkg-config c-stdaux ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-utf8";
+    rev = "314559cb9c63a2d9ac420669bc1b5aca7ad0dcf5";
+    sha256 = "18yvjxz3f7n15aicwwcsi099mgzp8f9vacpiywxlmflmzxaz13vi";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-utf8/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c20c1238c41..545445670257 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -378,6 +378,8 @@ with pkgs;
 
   c-list = callPackage ../development/libraries/c-util/c-list { };
 
+  c-utf8 = callPackage ../development/libraries/c-util/c-utf8 { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
