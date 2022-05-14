From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] c-stdaux: init at unstable-2022-05-16
Date: Sat, 14 May 2022 11:44:05 +0000
Message-ID: <173007.patch.9c45b86a17cc@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/9c45b86a17ccd0bad0617290863fb8ef6625eb0d
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-stdaux/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-stdaux/default.nix

diff --git a/pkgs/development/libraries/c-util/c-stdaux/default.nix b/pkgs/development/libraries/c-util/c-stdaux/default.nix
new file mode 100644
index 000000000000..09416adb1ee3
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-stdaux/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja }:
+
+stdenv.mkDerivation rec {
+  pname = "c-stdaux";
+  version = "unstable-2022-05-16";
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-stdaux";
+    rev = "adda5ff3e9d98648a4e01ad800fafd584e4640ce";
+    sha256 = "10rqvchbsbqq82vb9hqhhfrggm7b75szhacbal2xp1cn47f8gcax";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-stdaux/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc6c615b0b83..eed43d9adffe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -374,6 +374,8 @@ with pkgs;
 
   datalad = callPackage ../applications/version-management/datalad { };
 
+  c-stdaux = callPackage ../development/libraries/c-util/c-stdaux { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
