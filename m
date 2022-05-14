From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] c-shquote: init at unstable-2022-05-12
Date: Sat, 14 May 2022 11:44:09 +0000
Message-ID: <173007.patch.f6be536d1471@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/f6be536d147104aeb0dbbe5281a5773a5c8d20af
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-shquote/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-shquote/default.nix

diff --git a/pkgs/development/libraries/c-util/c-shquote/default.nix b/pkgs/development/libraries/c-util/c-shquote/default.nix
new file mode 100644
index 000000000000..f521d0f81e74
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-shquote/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja, c-stdaux }:
+
+stdenv.mkDerivation rec {
+  pname = "c-shquote";
+  version = "unstable-2022-05-12";
+
+  nativeBuildInputs = [ meson ninja pkg-config c-stdaux ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-shquote";
+    rev = "8b82a8cf51b6b85ae343e2e7842edd06b8cb0798";
+    sha256 = "1v56zxdyxhchz5j34kizkcp2aifa31p5a5w4qshimgk2d5bkf6jq";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-shquote/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce257f9142cd..8bc02f1a6447 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -382,6 +382,8 @@ with pkgs;
 
   c-rbtree = callPackage ../development/libraries/c-util/c-rbtree { };
 
+  c-shquote = callPackage ../development/libraries/c-util/c-shquote { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
