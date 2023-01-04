From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lv_font_conv: init at 1.5.2
Date: Wed, 04 Jan 2023 15:22:28 +0000
Message-ID: <209046.patch.7a2d3e2e5c1c@nixpkgs.nixlore.dev>
In-Reply-To: <209046@nixpkgs.nixlore.dev>
References: <209046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209046/commits/7a2d3e2e5c1ca3c340944215908312c9ef00cb11
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/lv_font_conv/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/misc/lv_font_conv/default.nix

diff --git a/pkgs/development/tools/misc/lv_font_conv/default.nix b/pkgs/development/tools/misc/lv_font_conv/default.nix
new file mode 100644
index 000000000000..e79a1d962982
--- /dev/null
+++ b/pkgs/development/tools/misc/lv_font_conv/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, python3
+, nix-update-script
+}:
+
+buildNpmPackage rec {
+  pname = "lv_font_conv";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "lvgl";
+    repo = pname;
+    rev = version;
+    hash = "sha256-7eTsmFSi4yvDz5zmBUD9r1sxKTDr+z5Vs3XKfzjyDYs=";
+  };
+
+  npmDepsHash = "sha256-D1gKMaODfqRtwPoXgUOz71LRVEKiFRaMblsdRVI7wo0=";
+
+  nativeBuildInputs = [
+    python3
+  ];
+
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
+  meta = with lib; {
+    description = "Converts fonts to the LVGL font format";
+    homepage = "https://github.com/lvgl/lv_font_conv";
+    changelog = "https://github.com/lvgl/lv_font_conv/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ raphaelr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 720530d117fc..8d782dc1cbcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17758,6 +17758,8 @@ with pkgs;
 
   lurk = callPackage ../development/tools/lurk { };
 
+  lv_font_conv = callPackage ../development/tools/misc/lv_font_conv { };
+
   malt = callPackage ../development/tools/profiling/malt {};
 
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
