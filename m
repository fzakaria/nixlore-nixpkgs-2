From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] flutter: package-overrides: olm: init
Date: Wed, 26 Apr 2023 07:21:13 +0000
Message-ID: <228282.patch.f151560cf02d@nixpkgs.nixlore.dev>
In-Reply-To: <228282@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282/commits/f151560cf02d9b43b1ba9aaa5836262a10426dd3
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/package-overrides/default.nix  |  1 +
 .../flutter/package-overrides/olm/default.nix        | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/compilers/flutter/package-overrides/olm/default.nix

diff --git a/pkgs/development/compilers/flutter/package-overrides/default.nix b/pkgs/development/compilers/flutter/package-overrides/default.nix
index 7b28cef6e575..c162929e336a 100644
--- a/pkgs/development/compilers/flutter/package-overrides/default.nix
+++ b/pkgs/development/compilers/flutter/package-overrides/default.nix
@@ -4,4 +4,5 @@
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   handy_window = callPackage ./handy-window { };
   matrix = callPackage ./matrix { };
+  olm = callPackage ./olm { };
 }
diff --git a/pkgs/development/compilers/flutter/package-overrides/olm/default.nix b/pkgs/development/compilers/flutter/package-overrides/olm/default.nix
new file mode 100644
index 000000000000..e91e8f393ca7
--- /dev/null
+++ b/pkgs/development/compilers/flutter/package-overrides/olm/default.nix
@@ -0,0 +1,12 @@
+{ olm
+}:
+
+{ ... }:
+
+{ runtimeDependencies ? [ ]
+, ...
+}:
+
+{
+  runtimeDependencies = runtimeDependencies ++ [ olm ];
+}
