From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harec: init at 2022042501
Date: Wed, 27 Apr 2022 04:58:19 +0000
Message-ID: <170569.patch.f15aa06466eb@nixpkgs.nixlore.dev>
In-Reply-To: <170569@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569/commits/f15aa06466eb2060d28a277f944c915d94e97b0f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hare programming language bootstrap compiler, commit for language itself
will follow.
---
 pkgs/development/compilers/hare/harec.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/compilers/hare/harec.nix

diff --git a/pkgs/development/compilers/hare/harec.nix b/pkgs/development/compilers/hare/harec.nix
new file mode 100644
index 000000000000..a30778bb6fff
--- /dev/null
+++ b/pkgs/development/compilers/hare/harec.nix
@@ -0,0 +1,25 @@
+{ fetchFromSourcehut, lib, qbe, stdenv }:
+stdenv.mkDerivation rec {
+  pname = "harec";
+  version = "unstable-2022-04-28";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = pname;
+    rev = "5c9990c863e8eaf8eb47d23b4fb9a73c9ce8056c";
+    sha256 = "0fxqb6kqwzxjjr384913naa0rg5wf42b84696q634jdmmhxkcl28";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ qbe ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://harelang.org";
+    description = "Hare programming language bootstrap compiler";
+    maintainers = with maintainers; [ ninjin ];
+    license = licenses.gpl3Only;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 511f3d20bcef..5f3ff195cf60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13487,6 +13487,8 @@ with pkgs;
 
   qbe = callPackage ../development/compilers/qbe { };
 
+  harec = callPackage ../development/compilers/hare/harec.nix { };
+
   rasm = callPackage ../development/compilers/rasm { };
 
   rgbds = callPackage ../development/compilers/rgbds { };
