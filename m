From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] flutter: package-overrides: matrix: init
Date: Wed, 26 Apr 2023 07:21:12 +0000
Message-ID: <228282.patch.04ed017ad77a@nixpkgs.nixlore.dev>
In-Reply-To: <228282@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282/commits/04ed017ad77a80bbf821990289b04d0b476cf439
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/package-overrides/default.nix  |  1 +
 .../flutter/package-overrides/matrix/default.nix     | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/compilers/flutter/package-overrides/matrix/default.nix

diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix
index dc4613fd5bb9..7b28cef6e575 100644
--- a/pkgs/development/compilers/flutter/package-overrides/default.nix
+++ b/pkgs/development/compilers/flutter/package-overrides/default.nix
@@ -3,4 +3,5 @@
 {
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   handy_window = callPackage ./handy-window { };
+  matrix = callPackage ./matrix { };
 }
diff --git a/pkgs/development/compilers/flutter/package-overrides/matrix/default.nix b/pkgs/development/compilers/flutter/package-overrides/matrix/default.nix
new file mode 100644
index 000000000000..fb1adafa3208
--- /dev/null
+++ b/pkgs/development/compilers/flutter/package-overrides/matrix/default.nix
@@ -0,0 +1,12 @@
+{ openssl
+}:
+
+{ ... }:
+
+{ runtimeDependencies ? [ ]
+, ...
+}:
+
+{
+  runtimeDependencies = runtimeDependencies ++ [ openssl ];
+}
