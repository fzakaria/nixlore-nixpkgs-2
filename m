From: "Peter Woodman" <peter@shortbus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srisum: init at 5.0.0
Date: Fri, 18 Aug 2023 19:39:18 +0000
Message-ID: <250018.patch.b0146128dfde@nixpkgs.nixlore.dev>
In-Reply-To: <250018@nixpkgs.nixlore.dev>
References: <250018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250018/commits/b0146128dfdee0d1d9b22569a3a509a6018503e0
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a small utility in the shape of shasum to generate subresource
integrity hashes on the command line.
---
 pkgs/tools/misc/srisum/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/srisum/default.nix

diff --git a/pkgs/tools/misc/srisum/default.nix b/pkgs/tools/misc/srisum/default.nix
new file mode 100644
index 000000000000..04fe962f97ad
--- /dev/null
+++ b/pkgs/tools/misc/srisum/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "srisum";
+  version = "5.0.0";
+
+  src = fetchFromGitHub {
+    owner = "zkat";
+    repo = "srisum-rs";
+    rev = "v${version}";
+    hash = "sha256-Nw3uTGOcz1ivAm9X+PnOdNA937wuK3vtJQ0iJHlHVdw=";
+  };
+  cargoHash = "sha256-q6FGykY+HmU3/jMaGRO36OlYGVLG9mU8yZ8j/Shux3s=";
+
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "A command-line utility to compute and check subresource integrity hashes";
+    homepage = "https://github.com/zkat/srisum-rs";
+    changelog = "https://github.com/zkat/srisum-rs/raw/v${version}/CHANGELOG.md";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ pjjw ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a02f74f1b7c..9a099558c87d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28588,6 +28588,8 @@ with pkgs;
 
   skopeo = callPackage ../development/tools/skopeo { };
 
+  srisum = callPackage ../tools/misc/srisum { };
+
   smem = callPackage ../os-specific/linux/smem { };
 
   smimesign = callPackage ../os-specific/darwin/smimesign { };
