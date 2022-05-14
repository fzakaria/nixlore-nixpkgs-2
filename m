From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] c-ini: init at 2022-05-12
Date: Sat, 14 May 2022 11:44:10 +0000
Message-ID: <173007.patch.378fd7f6da99@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/378fd7f6da992158ac2cc1bec3a8df15f3b3aa94
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-ini/default.nix        | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-ini/default.nix

diff --git a/pkgs/development/libraries/c-util/c-ini/default.nix b/pkgs/development/libraries/c-util/c-ini/default.nix
new file mode 100644
index 000000000000..f73635726cde
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-ini/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja, c-stdaux, c-list, c-utf8, c-rbtree }:
+
+stdenv.mkDerivation rec {
+  pname = "c-ini";
+  version = "unstable-2022-05-12";
+
+  nativeBuildInputs = [
+    meson ninja pkg-config
+    c-stdaux c-list c-utf8 c-rbtree
+  ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-ini";
+    rev = "a44543e41ea1a86a85152f6fe7c56e4f86bb3ce6";
+    sha256 = "18hy4zv89pkc5bwjl66ik0hwvpjzzh3akx8ji5h9r33j1ynlkva6";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-ini/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bc02f1a6447..4dbce18d7ce5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -384,6 +384,8 @@ with pkgs;
 
   c-shquote = callPackage ../development/libraries/c-util/c-shquote { };
 
+  c-ini = callPackage ../development/libraries/c-util/c-ini { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
