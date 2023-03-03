From: "Berry Phillips" <berry@berryp.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian-export: init at 22.11.0
Date: Fri, 03 Mar 2023 10:37:38 +0000
Message-ID: <219334.patch.255613063f1a@nixpkgs.nixlore.dev>
In-Reply-To: <219334@nixpkgs.nixlore.dev>
References: <219334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219334/commits/255613063f1a1a09af35a6ae699583cd9063feba
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/obsidian-export/default.nix          | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/misc/obsidian-export/default.nix

diff --git a/pkgs/applications/misc/obsidian-export/default.nix b/pkgs/applications/misc/obsidian-export/default.nix
new file mode 100644
index 000000000000..4c06e6197087
--- /dev/null
+++ b/pkgs/applications/misc/obsidian-export/default.nix
@@ -0,0 +1,21 @@
+{ lib, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "obsidian-export";
+  version = "22.11.0";
+
+  src = builtins.fetchGit {
+    url = "https://github.com/zoni/obsidian-export.git";
+    ref = "refs/tags/v${version}";
+    rev = "83ab69aedd7480e60d3498d7bb6490d9972e1e32";
+  };
+
+  cargoSha256 = "sha256-XYk7AW02Hhn6SVX6UQpZ054N1xXdQFS8XxllWMMxumY=";
+
+  meta = with lib; {
+    description = "Rust library and CLI to export an Obsidian vault to regular Markdown";
+    homepage = "https://github.com/zoni/obsidian-export";
+    license = with lib.licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ berryp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b7e2fad9bb4..6334d477ff3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31635,6 +31635,8 @@ with pkgs;
 
   obsidian = callPackage ../applications/misc/obsidian { };
 
+  obsidian-export = callPackage ../applications/misc/obsidian-export { };
+
   octoprint = callPackage ../applications/misc/octoprint { };
 
   oculante = callPackage ../applications/graphics/oculante { };
