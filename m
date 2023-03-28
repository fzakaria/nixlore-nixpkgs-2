From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] Revert "Revert "tmpreaper: init at 1.6.17""
Date: Tue, 28 Mar 2023 21:09:15 +0000
Message-ID: <223631.patch.019af50fdfd0@nixpkgs.nixlore.dev>
In-Reply-To: <223631@nixpkgs.nixlore.dev>
References: <223631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223631/commits/019af50fdfd0db88037e7aa7c70bd7b1771f5fcd
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 90425a903823ee70936e55780833970b1c5c122a.
---
 maintainers/maintainer-list.nix       |  6 ++++++
 pkgs/tools/misc/tmpreaper/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/tmpreaper/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4eefe3bea0f5..77d7a3875f6d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9305,6 +9305,12 @@
     github = "marius851000";
     githubId = 22586596;
   };
+  mar-jac = {
+    name = "marjac";
+    email = "mar.jacq0296@gmail.com";
+    github = "mar-jac";
+    githubId = 55053226";
+  };
   markbeep = {
     email = "mrkswrn@gmail.com";
     github = "markbeep";
diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
new file mode 100644
index 000000000000..bea25aa69f79
--- /dev/null
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -0,0 +1,20 @@
+{ lib, stdenv, fetchurl, e2fsprogs }:
+
+stdenv.mkDerivation rec {
+  pname = "tmpreaper";
+  version = "1.6.17";
+  src = fetchurl {
+    url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
+    sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
+  };
+
+  nativeBuildInputs = [ e2fsprogs.dev ];
+
+  meta = with lib; {
+    description = "Clean up files in directories based on their age";
+    homepage = "https://packages.debian.org/sid/tmpreaper";
+    license = "lib.licenses.gpl2Only";
+    platforms = [ "x86_64-darwin" "aarch64-darwin" "x86_64-linux" "aarch64-linux" ];
+    maintainers = with maintainers; [ mar-jac ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00fd1bb285e3..963087467663 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12797,6 +12797,8 @@ with pkgs;
 
   tmate-ssh-server = callPackage ../servers/tmate-ssh-server { };
 
+  tmpreaper = callPackage ../tools/misc/tmpreaper  { };
+
   tmpwatch = callPackage ../tools/misc/tmpwatch  { };
 
   tmpmail = callPackage ../applications/networking/tmpmail { };
