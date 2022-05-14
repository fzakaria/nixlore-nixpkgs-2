From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] c-rbtree: init at unstable-2022-05-03
Date: Sat, 14 May 2022 11:44:08 +0000
Message-ID: <173007.patch.a126a635fd60@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/a126a635fd602dc6e2afa4bbf225015ff3428784
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-rbtree/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-rbtree/default.nix

diff --git a/pkgs/development/libraries/c-util/c-rbtree/default.nix b/pkgs/development/libraries/c-util/c-rbtree/default.nix
new file mode 100644
index 000000000000..2c4cf78f0031
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-rbtree/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja, c-stdaux }:
+
+stdenv.mkDerivation rec {
+  pname = "c-rbtree";
+  version = "unstable-2022-05-03";
+
+  nativeBuildInputs = [ meson ninja pkg-config c-stdaux ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-rbtree";
+    rev = "9b9713aeb9eca98566a85c8c90a02942ea430819";
+    sha256 = "0wd6jjwv0rvhg7ficyzj6xbcirkcz2a3msax6pinj1n65bf2574g";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-rbtree/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 545445670257..ce257f9142cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -380,6 +380,8 @@ with pkgs;
 
   c-utf8 = callPackage ../development/libraries/c-util/c-utf8 { };
 
+  c-rbtree = callPackage ../development/libraries/c-util/c-rbtree { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
