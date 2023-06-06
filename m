From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shipyard: rename to jumppad
Date: Tue, 06 Jun 2023 08:05:06 +0000
Message-ID: <236228.patch.a1fc0a937548@nixpkgs.nixlore.dev>
In-Reply-To: <236228@nixpkgs.nixlore.dev>
References: <236228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236228/commits/a1fc0a9375488be9dd62935088b54f4dacc79924
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/jumppad/default.nix | 29 +++++++++++++++++++
 .../tools/virtualization/shipyard/default.nix | 29 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 +--
 4 files changed, 32 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/tools/virtualization/jumppad/default.nix
 delete mode 100644 pkgs/tools/virtualization/shipyard/default.nix

diff --git a/pkgs/tools/virtualization/jumppad/default.nix b/pkgs/tools/virtualization/jumppad/default.nix
new file mode 100644
index 000000000000..1742e2d95835
--- /dev/null
+++ b/pkgs/tools/virtualization/jumppad/default.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "jumppad";
+  version = "0.5.27";
+
+  src = fetchFromGitHub {
+    owner = "jumppad-labs";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-WTywuQ1sl5zKpwUYyHFb+eTRxlUUDWFIrmhsPDB+iyc=";
+  };
+  vendorHash = "sha256-OtixGeQY1wPqs3WU6gKvrzEgxnMORxr4BWCpn/VYxRc=";
+
+  ldflags = [
+    "-s" "-w" "-X main.version=${version}"
+  ];
+
+  # Tests require a large variety of tools and resources to run including
+  # Kubernetes, Docker, and GCC.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A tool for building modern cloud native development environments";
+    homepage = "https://jumppad.dev";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ cpcloud ];
+  };
+}
diff --git a/pkgs/tools/virtualization/shipyard/default.nix b/pkgs/tools/virtualization/shipyard/default.nix
deleted file mode 100644
index c462573c0621..000000000000
--- a/pkgs/tools/virtualization/shipyard/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "shipyard";
-  version = "0.5.27";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "shipyard-run";
-    repo = pname;
-    sha256 = "sha256-WTywuQ1sl5zKpwUYyHFb+eTRxlUUDWFIrmhsPDB+iyc=";
-  };
-  vendorHash = "sha256-OtixGeQY1wPqs3WU6gKvrzEgxnMORxr4BWCpn/VYxRc=";
-
-  ldflags = [
-    "-s" "-w" "-X main.version=${version}"
-  ];
-
-  # Tests require a large variety of tools and resources to run including
-  # Kubernetes, Docker, and GCC.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Shipyard is a tool for building modern cloud native development environments";
-    homepage = "https://shipyard.run";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ cpcloud ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 73e15e89f27e..cbdaeb1b0b40 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1511,6 +1511,7 @@ mapAliases ({
   shared_mime_info = throw "'shared_mime_info' has been renamed to/replaced by 'shared-mime-info'"; # Converted to throw 2022-02-22
   inherit (libsForQt5.mauiPackages) shelf; # added 2022-05-17
   shellinabox = throw "shellinabox has been removed from nixpkgs, as it was unmaintained upstream"; # Added 2021-12-15
+  shipyard = jumppad; # Added 2023-06-06
   sickbeard = throw "sickbeard has been removed from nixpkgs, as it was unmaintained"; # Added 2022-01-01
   sickrage = throw "sickbeard has been removed from nixpkgs, as it was unmaintained"; # Added 2022-01-01
   sigurlx = throw "sigurlx has been removed (upstream is gone)"; # Added 2022-01-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07395e7ffe6e..66ca8f892a65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5312,6 +5312,8 @@ with pkgs;
 
   joystickwake = callPackage ../tools/games/joystickwake { };
 
+  jumppad = callPackage ../tools/virtualization/jumppad { };
+
   jwt-cli = callPackage ../tools/security/jwt-cli {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
@@ -5849,8 +5851,6 @@ with pkgs;
 
   simdjson = callPackage ../development/libraries/simdjson { };
 
-  shipyard = callPackage ../tools/virtualization/shipyard { };
-
   shisho = callPackage ../tools/security/shisho { };
 
   sigslot = callPackage ../development/libraries/sigslot { };
