From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] saber: init at 0.3.15
Date: Sun, 13 Nov 2022 20:34:50 +0000
Message-ID: <201075.patch.fc739258f0de@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075/commits/fc739258f0de04faf8364c5da197fb53174b1fe3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/saber/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/graphics/saber/default.nix

diff --git a/pkgs/applications/graphics/saber/default.nix b/pkgs/applications/graphics/saber/default.nix
new file mode 100644
index 000000000000..79fb01eb06a4
--- /dev/null
+++ b/pkgs/applications/graphics/saber/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, flutter
+, fetchFromGitHub
+, cmake
+}:
+
+flutter.mkFlutterApp rec {
+  pname = "saber";
+  version = "0.3.15";
+
+  src = fetchFromGitHub {
+    owner = "adil192";
+    repo = "saber";
+    rev = "v${version}";
+    hash = "sha256-uLraG7ZDmG+Z2MV6H15v8ZrQYdELQp1ypU3IFNBq/14=";
+  };
+
+  vendorHash = "sha256-U2VROQPIRxF8KVupcnQTqOoJtiaQz+UMXn4O0AD8B+8=";
+
+  meta = {
+    description = "Cross-platform libre handwritten notes app";
+    homepage = "https://github.com/adil192/saber";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e81acf393a..d1845845190b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31747,6 +31747,8 @@ with pkgs;
 
   udiskie = callPackage ../applications/misc/udiskie { };
 
+  saber = callPackage ../applications/graphics/saber { };
+
   sacc = callPackage ../applications/networking/gopher/sacc { };
 
   sayonara = libsForQt514.callPackage ../applications/audio/sayonara { };
