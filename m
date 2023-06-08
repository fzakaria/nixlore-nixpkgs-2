From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phira: init at 0.3.3
Date: Thu, 08 Jun 2023 12:56:18 +0000
Message-ID: <236648.patch.584b622eae35@nixpkgs.nixlore.dev>
In-Reply-To: <236648@nixpkgs.nixlore.dev>
References: <236648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236648/commits/584b622eae350027583b042a5564dcf170c3bdbc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/phira/default.nix    | 57 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/games/phira/default.nix

diff --git a/pkgs/games/phira/default.nix b/pkgs/games/phira/default.nix
new file mode 100644
index 000000000000..303b2fc41146
--- /dev/null
+++ b/pkgs/games/phira/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, perl
+, wrapGAppsHook
+, openssl
+, alsa-lib
+, at-spi2-atk
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "phira";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "TeamFlos";
+    repo = pname;
+    rev = "666797936a05743c4e2c45646a7873381210590c";
+    hash = "sha256-JxsZ4UAvYtu5X7qGFLSsi1FgRQ0bpeVDquad4F0Cdsc=";
+  };
+
+  cargoLock = {
+    lockFile = "${src}/Cargo.lock";
+    outputHashes = {
+      "macroquad-0.3.25" = "sha256-mfj5NqoZaEJ2lxZf9gC0izhaNyvWHe4Dqk7UIFGbH8I=";
+      "miniquad-0.3.15" = "sha256-enX7pJgRX2OQ7PX2SAKhzU/xoB/tT3WzS4OkEmgmPOA=";
+      "phira-mp-client-0.1.0" = "sha256-nMmr5An13zdSUBW/tUz1q8mHWXTiV+buWcBM05DBpQQ=";
+      "sasa-0.1.0" = "sha256-NI1e3chagF//h6hwDckU1qOPkG1V7abxa5mVws4Uvfw=";
+    };
+  };
+
+  postPatch = ''
+    cp ${cargoLock.lockFile} Cargo.lock
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    perl # openssl-sys
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    openssl
+    alsa-lib
+    at-spi2-atk
+  ];
+
+  meta = with lib; {
+    description = "a non-commercial community-driven rhythm game inspired by Phigros";
+    homepage = "https://github.com/TeamFlos/phira";
+    license = licenses.gpl3Plus;
+    mainProgram = "phira-main";
+    maintainers = with maintainers; [ aleksana ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61b2cc4edbeb..fb8edf2406f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28874,6 +28874,8 @@ with pkgs;
 
   phinger-cursors = callPackage ../data/icons/phinger-cursors { };
 
+  phira = callPackage ../games/phira { };
+
   qogir-icon-theme = callPackage ../data/icons/qogir-icon-theme { };
 
   qogir-kde = callPackage ../data/themes/qogir-kde { };
