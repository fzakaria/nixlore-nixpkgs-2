From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deploy-rs: init 2022-05-26
Date: Tue, 26 Jul 2022 10:18:07 +0000
Message-ID: <182950.patch.45cf93054920@nixpkgs.nixlore.dev>
In-Reply-To: <182950@nixpkgs.nixlore.dev>
References: <182950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182950/commits/45cf93054920d3eab3199903e1807b0338e7a932
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/deploy-rs/default.nix  | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/package-management/deploy-rs/default.nix

diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
new file mode 100644
index 000000000000..d10389bffcb2
--- /dev/null
+++ b/pkgs/tools/package-management/deploy-rs/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "deploy-rs-unstable";
+  version = "2022-05-26";
+
+  src = fetchFromGitHub {
+    owner = "serokell";
+    repo = "deploy-rs";
+    rev = "184349d8149436748986d1bdba087e4149e9c160";
+    sha256 = "sha256-kJ0ENmnQJ4qL2FeYKZba9kvv1KmIuB3NVpBwMeI7AJQ=";
+  };
+
+  cargoHash = "sha256-Ocb1kwNDfODGceCaCJ16CTGGTxIQacgHQ3I6HIR/EUo=";
+
+  meta = with lib; {
+    description = " A simple multi-profile Nix-flake deploy tool. ";
+    homepage = "https://github.com/serokell/deploy-rs";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.teutat3s ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df7aaa7ff1fb..9866d722988b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34679,6 +34679,8 @@ with pkgs;
 
   dell-530cdn = callPackage ../misc/drivers/dell-530cdn {};
 
+  deploy-rs = callPackage ../tools/package-management/deploy-rs {};
+
   dockutil = callPackage ../os-specific/darwin/dockutil { };
 
   eiciel = callPackage ../tools/filesystems/eiciel { };
