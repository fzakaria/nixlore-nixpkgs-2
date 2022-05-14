From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] c-dvar: init at 2022-05-12
Date: Sat, 14 May 2022 11:44:11 +0000
Message-ID: <173007.patch.35cb05a15110@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007/commits/35cb05a15110e0ccb41f5e5282358c197a6a7b92
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/c-util/c-dvar/default.nix       | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/c-util/c-dvar/default.nix

diff --git a/pkgs/development/libraries/c-util/c-dvar/default.nix b/pkgs/development/libraries/c-util/c-dvar/default.nix
new file mode 100644
index 000000000000..596bd369ef5d
--- /dev/null
+++ b/pkgs/development/libraries/c-util/c-dvar/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, meson, ninja
+, c-stdaux, c-utf8 }:
+
+stdenv.mkDerivation rec {
+  pname = "c-dvar";
+  version = "unstable-2022-05-03";
+
+  nativeBuildInputs = [
+    meson ninja pkg-config
+    c-stdaux c-utf8
+  ];
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-dvar";
+    rev = "139ea946b0c4f711d0eb07bc7b282eec43c81085";
+    sha256 = "1v2ddqy24mr8j5flalyayxrvs571vix0vcxmfpk10ryl76q2j02s";
+  };
+
+  meta = with lib; {
+    description = "Common Utility Libraries for C11";
+    homepage    = "https://c-util.github.io/c-dvar/";
+    license     = licenses.asl20;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ xaverdh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4dbce18d7ce5..5604542c5eb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -386,6 +386,8 @@ with pkgs;
 
   c-ini = callPackage ../development/libraries/c-util/c-ini { };
 
+  c-dvar = callPackage ../development/libraries/c-util/c-dvar { };
+
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
