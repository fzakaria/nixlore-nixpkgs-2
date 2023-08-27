From: "Ashvith Shetty" <113123021+Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tau-hydrogen: init at 1.0.11
Date: Sun, 27 Aug 2023 20:04:58 +0000
Message-ID: <251846.patch.ef8ed516be80@nixpkgs.nixlore.dev>
In-Reply-To: <251846@nixpkgs.nixlore.dev>
References: <251846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251846/commits/ef8ed516be809064c7b720b06f68bbb3f79002f1
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/data/icons/tau-hydrogen/default.nix

Co-authored-by: Lord-Valen <46138807+Lord-Valen@users.noreply.github.com>

Update pkgs/data/icons/tau-hydrogen/default.nix

Co-authored-by: Lily Foster <lily@lily.flowers>

Update pkgs/data/icons/tau-hydrogen/default.nix

Co-authored-by: Lily Foster <lily@lily.flowers>

Update pkgs/data/icons/tau-hydrogen/default.nix

Co-authored-by: Lily Foster <lily@lily.flowers>
---
 pkgs/data/icons/tau-hydrogen/default.nix | 36 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/data/icons/tau-hydrogen/default.nix

diff --git a/pkgs/data/icons/tau-hydrogen/default.nix b/pkgs/data/icons/tau-hydrogen/default.nix
new file mode 100644
index 0000000000000..3f7aa63526dd1
--- /dev/null
+++ b/pkgs/data/icons/tau-hydrogen/default.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  librsvg,
+  xorg
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tau-hydrogen";
+  version = "1.0.11";
+
+  src = fetchFromGitHub {
+    owner = "tau-OS";
+    repo = "tau-hydrogen";
+    rev = finalAttrs.version;
+    hash = "sha256-ECrRWWS/Am0lfCIJw/BVZg53oLw79Im8d8KgAYxE+pw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    librsvg
+    xorg.xcursorgen
+  ];
+
+  meta = with lib; {
+    description = "The GTK icon theme for tauOS";
+    homepage = "https://github.com/tau-OS/tau-hydrogen";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ashvith-shetty ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b1857254af0d..836bdc4fab619 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30060,6 +30060,8 @@ with pkgs;
     gtk = res.gtk2;
   };
 
+  tau-hydrogen = callPackage ../data/icons/tau-hydrogen { };
+
   theme-jade1 = callPackage ../data/themes/jade1 { };
 
   theme-obsidian2 = callPackage ../data/themes/obsidian2 { };
