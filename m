From: "Sebastien Iooss" <archimist.linux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] austin: init at version 3.3.0
Date: Sun, 06 Mar 2022 10:37:57 +0000
Message-ID: <162990.patch.028b3d02908f@nixpkgs.nixlore.dev>
In-Reply-To: <162990@nixpkgs.nixlore.dev>
References: <162990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162990/commits/028b3d02908f1361206e708f0e85946b5710a63d
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           |  6 ++++
 pkgs/development/tools/austin/default.nix | 39 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/tools/austin/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d6bc60ea36bf..0e15376b6e28 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9455,6 +9455,12 @@
     github = "nessdoor";
     githubId = 25993494;
   };
+  net-mist = {
+    email = "archimist.linux@gmail.com";
+    github = "Net-Mist";
+    githubId = 13920346;
+    name = "Sébastien Iooss";
+  };
   netali = {
     name = "Jennifer Graul";
     email = "me@netali.de";
diff --git a/pkgs/development/tools/austin/default.nix b/pkgs/development/tools/austin/default.nix
new file mode 100644
index 000000000000..c5baf264bce1
--- /dev/null
+++ b/pkgs/development/tools/austin/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, python310
+}:
+
+stdenv.mkDerivation rec {
+  pname = "austin";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "P403n1x87";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Wfw6xSIlOqvIdgN3WQqvB3A6jWM2Ba6NtDEUeB4eHos=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    python310
+  ];
+  strictDeps = true;
+
+  # test/__init__.py requests support of the pattern matching, valid only in
+  # python 3.10
+  checkInputs = [
+    python310.pkgs.flaky
+    python310.pkgs.pytestCheckHook
+  ];
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Python frame stack sampler for CPython";
+    homepage = "https://github.com/P403n1x87/austin";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ net-mist ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1733a14dbb4..6cd33a496858 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13014,6 +13014,8 @@ with pkgs;
 
   ats-acc = callPackage ../development/tools/ats-acc { };
 
+  austin = callPackage ../development/tools/austin { };
+
   avra = callPackage ../development/compilers/avra { };
 
   ballerina = callPackage ../development/compilers/ballerina { };
