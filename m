From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] flutter: package-overrides: flutter_secure_storage_linux: init
Date: Wed, 26 Apr 2023 07:21:10 +0000
Message-ID: <228282.patch.26e9b52d948e@nixpkgs.nixlore.dev>
In-Reply-To: <228282@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282/commits/26e9b52d948eee3b763ed465a7d72c37a9730645
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/package-overrides/default.nix       |  1 +
 .../flutter-secure-storage-linux/default.nix    | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix

diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix
index 4a3fcd1cded0..6541c367bef5 100644
--- a/pkgs/development/compilers/flutter/package-overrides/default.nix
+++ b/pkgs/development/compilers/flutter/package-overrides/default.nix
@@ -1,4 +1,5 @@
 { callPackage }:
 
 {
+  flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
 }
diff --git a/pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix
new file mode 100644
index 000000000000..91a61cb6c603
--- /dev/null
+++ b/pkgs/development/compilers/flutter/package-overrides/flutter-secure-storage-linux/default.nix
@@ -0,0 +1,17 @@
+{ lib
+, pkg-config
+, libsecret
+, jsoncpp
+}:
+
+{ ... }:
+
+{ nativeBuildInputs ? [ ]
+, buildInputs ? [ ]
+, ...
+}:
+
+{
+  nativeBuildInputs = [ pkg-config ] ++ nativeBuildInputs;
+  buildInputs = [ libsecret jsoncpp ] ++ buildInputs;
+}
