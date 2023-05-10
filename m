From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] icu73: init at 73.1
Date: Wed, 10 May 2023 07:13:40 +0000
Message-ID: <231026.patch.4a7ab822a6db@nixpkgs.nixlore.dev>
In-Reply-To: <231026@nixpkgs.nixlore.dev>
References: <231026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231026/commits/4a7ab822a6dbe90b2c08f662dcad7dc607ad718f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://icu.unicode.org/download/73
---
 pkgs/development/libraries/icu/73.nix | 4 ++++
 pkgs/top-level/all-packages.nix       | 3 +++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/libraries/icu/73.nix

diff --git a/pkgs/development/libraries/icu/73.nix b/pkgs/development/libraries/icu/73.nix
new file mode 100644
index 000000000000..1a5536c0ce84
--- /dev/null
+++ b/pkgs/development/libraries/icu/73.nix
@@ -0,0 +1,4 @@
+import ./base.nix {
+  version = "73.1";
+  sha256 = "sha256-pFdDHeFktKp+ygDtE00A37+Ip3xphqEK53dPwHa7jEU=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f6585d4f5a0..1bd4f74ad58a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20910,6 +20910,9 @@ with pkgs;
   icu72 = callPackage ../development/libraries/icu/72.nix ({
     nativeBuildRoot = buildPackages.icu72.override { buildRootOnly = true; };
   });
+  icu73 = callPackage ../development/libraries/icu/73.nix ({
+    nativeBuildRoot = buildPackages.icu72.override { buildRootOnly = true; };
+  });
 
   icu = icu72;
 
