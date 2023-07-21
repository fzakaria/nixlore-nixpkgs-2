From: "jackkav" <jackkav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] draft
Date: Fri, 21 Jul 2023 00:02:33 +0000
Message-ID: <244595.patch.c0cd082a21ac@nixpkgs.nixlore.dev>
In-Reply-To: <244595@nixpkgs.nixlore.dev>
References: <244595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244595/commits/c0cd082a21aca14d1197cb51c9cd10a3f1a3ea12
X-GitHub-Login: jackkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/stremio-service/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/video/stremio-service/default.nix

diff --git a/pkgs/applications/video/stremio-service/default.nix b/pkgs/applications/video/stremio-service/default.nix
new file mode 100644
index 000000000000..1be6cdc70035
--- /dev/null
+++ b/pkgs/applications/video/stremio-service/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "stremio-service";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "Stremio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1hqps7l5qrjh9f914r5i6kmcz6f1yb951nv4lby0cjnp5l253kps";
+  };
+
+  cargoSha256 = "03wf9r2csi6jpa7v5sw5lpxkrk4wfzwmzx7k3991q3bdjzcwnnwp";
+
+  meta = with lib; {
+    description = "A companion app for Stremio Web";
+    homepage = "https://github.com/Stremio/stremio-service";
+    license = licenses.unlicense;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7da8703dac6..7a5f3527f58b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12964,6 +12964,8 @@ with pkgs;
 
   stremio = qt5.callPackage ../applications/video/stremio { };
 
+  stremio-service = qt5.callPackage ../applications/video/stremio-service { };
+
   sunwait = callPackage ../applications/misc/sunwait { };
 
   sunpaper = callPackage ../tools/X11/sunpaper { };
