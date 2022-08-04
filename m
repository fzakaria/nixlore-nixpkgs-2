From: =?utf-8?q?Ferry_J=C3=A9r=C3=A9mie?= <ferryjeremie@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] machin init at 0.5.2
Date: Thu, 04 Aug 2022 22:40:06 +0000
Message-ID: <185162.patch.8eafe7e66cd6@nixpkgs.nixlore.dev>
In-Reply-To: <185162@nixpkgs.nixlore.dev>
References: <185162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185162/commits/8eafe7e66cd66093796a6439760528e011e5996d
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/machin/default.nix | 32 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/machin/default.nix

diff --git a/pkgs/tools/misc/machin/default.nix b/pkgs/tools/misc/machin/default.nix
new file mode 100644
index 000000000000..58974540c7dd
--- /dev/null
+++ b/pkgs/tools/misc/machin/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, nasm
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "machin";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "mothsart";
+    repo = pname;
+    rev = version;
+    sha256 = "0b1l8gw60zs58wckm82v9jiw1q6b65srr523snyrp7iibh9vnb7d";
+  };
+
+  cargoSha256 = "1afynsf1xpys42bvii3rlrm4p2bl36sziby28r8lrwp7947bs800";
+
+  nativeBuildInputs = [ nasm ];
+
+  postInstall = "make PREFIX=$out copy-data";
+
+  meta = with lib; {
+    description = "A cli program that simplifies file conversions and batch processing. It's inspired from filter/map/reduce";
+    homepage = "https://github.com/mothsart/machin";
+    changelog = "https://github.com/mothsart/machin/releases/tag/${version}";
+    maintainers = with maintainers; [ mothsart ];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce94bb7392ea..b256378c73ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4154,6 +4154,8 @@ with pkgs;
 
   lynis = callPackage ../tools/security/lynis { };
 
+  machin = callPackage ../tools/misc/machin { };
+
   maigret = callPackage ../tools/security/maigret { };
 
   maliit-framework = libsForQt5.callPackage ../applications/misc/maliit-framework { };
