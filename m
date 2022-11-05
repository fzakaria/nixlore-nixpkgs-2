From: "Matthew Toohey" <contact@mtoohey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gickup: init at 0.10.10
Date: Sat, 05 Nov 2022 03:47:40 +0000
Message-ID: <199637.patch.389dee01c435@nixpkgs.nixlore.dev>
In-Reply-To: <199637@nixpkgs.nixlore.dev>
References: <199637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199637/commits/389dee01c4351d5ca86e00ae68db3fc1f1d60a74
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gickup/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/version-management/gickup/default.nix

diff --git a/pkgs/applications/version-management/gickup/default.nix b/pkgs/applications/version-management/gickup/default.nix
new file mode 100644
index 000000000000..577c009eb6ab
--- /dev/null
+++ b/pkgs/applications/version-management/gickup/default.nix
@@ -0,0 +1,23 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "gickup";
+  version = "0.10.10";
+
+  src = fetchFromGitHub {
+    owner = "cooperspencer";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "ZN8QbVOGrBmIplg9h2WRjrIKwtMwOr4yPblIlTXG2AY=";
+  };
+
+  ldflags = [ "-X" "main.version=v${version}" ];
+  vendorSha256 = "wpGNxMATe0muHhuEtRUj3S9ougK0BHvv6hiYi3xeP1E=";
+
+  meta = with lib; {
+    description = "A tool to backup all your favorite repos";
+    homepage = "https://github.com/cooperspencer/gickup";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mtoohey ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c980e42a9f7d..ea227b3ee164 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28856,6 +28856,8 @@ with pkgs;
 
   ghostwriter = libsForQt5.callPackage ../applications/editors/ghostwriter { };
 
+  gickup = callPackage ../applications/version-management/gickup { };
+
   globe-cli = callPackage ../applications/misc/globe-cli { };
 
   gnss-sdr = callPackage ../applications/radio/gnss-sdr { };
