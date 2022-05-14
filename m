From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] c-list: init at unstable-2022-05-03
Date: Sat, 14 May 2022 11:44:06 +0000
Message-ID: <173007.patch.9d0436d3b579@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/9d0436d3b579931728e83a786f0fa7e33e14865e
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-list/default.nix       | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-list/default.nix

diff --git a/pkgs/development/libraries/c-util/c-list/default.nix b/pkgs/development/libraries/c-util/c-list/default.nix
new file mode 100644
index 000000000000..777402a4e919
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-list/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja, c-stdaux }:
+
+stdenv.mkDerivation rec {
+  pname = "c-list";
+  version = "unstable-2022-05-03";
+
+  nativeBuildInputs = [ meson ninja pkg-config c-stdaux ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-list";
+    rev = "b86ba656ac22b00fe785b2f058123e807f97c109";
+    sha256 = "1kb99ws6kkpbc08g32n4sb4pmga7ahlgmlhy254wc32yx7gsxla0";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-list/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed43d9adffe..9c20c1238c41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -376,6 +376,8 @@ with pkgs;
 
   c-stdaux = callPackage ../development/libraries/c-util/c-stdaux { };
 
+  c-list = callPackage ../development/libraries/c-util/c-list { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
