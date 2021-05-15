From: "Payas Relekar" <relekarpayas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing_exporter: init at 0.3.0
Date: Sat, 15 May 2021 07:15:52 +0000
Message-ID: <123070.patch.c9502643c94b@nixpkgs.nixlore.dev>
In-Reply-To: <123070@nixpkgs.nixlore.dev>
References: <123070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123070/commits/c9502643c94badb305d5f154570bbd4ddb2bb60f
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/syncthing_exporter/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/syncthing_exporter/default.nix

diff --git a/pkgs/applications/misc/syncthing_exporter/default.nix b/pkgs/applications/misc/syncthing_exporter/default.nix
new file mode 100644
index 000000000000..d7517cd9de5e
--- /dev/null
+++ b/pkgs/applications/misc/syncthing_exporter/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "syncthing_exporter";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "f100024";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-C3YnGs7A19No7tY7tIilwKi55n4S8x5whfyiAqMxMj0=";
+  };
+
+  vendorSha256 = "sha256-JbrCgt5Tu65IZNqtz3OvIESwYO1p6cH1ohzkVc1pwTE=";
+
+  postInstallCheck = ''
+    $out/bin/syncthing_exporter --version > /dev/null
+  '';
+
+  meta = with lib; {
+    description = "Syncthing metrics exporter for prometheus";
+    homepage = "https://github.com/f100024/syncthing_exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ payas ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da6c96bb2a13..f374afac7cf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26273,6 +26273,8 @@ in
     systemdSupport = true;
   };
 
+  syncthing_exporter = callPackage ../applications/misc/syncthing_exporter { };
+
   synergy = libsForQt5.callPackage ../applications/misc/synergy {
     stdenv = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa CoreServices ScreenSaver;
