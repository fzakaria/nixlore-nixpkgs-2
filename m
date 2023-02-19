From: "buffet" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl386: init at 2022-03-07
Date: Sun, 19 Feb 2023 18:47:39 +0000
Message-ID: <217195.patch.566731c559e4@nixpkgs.nixlore.dev>
In-Reply-To: <217195@nixpkgs.nixlore.dev>
References: <217195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217195/commits/566731c559e4af393776525942a486ca65df7b16
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/apl386/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/fonts/apl386/default.nix

diff --git a/pkgs/data/fonts/apl386/default.nix b/pkgs/data/fonts/apl386/default.nix
new file mode 100644
index 000000000000..99b41062e14a
--- /dev/null
+++ b/pkgs/data/fonts/apl386/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation {
+  pname = "apl386";
+  version = "2022-03-07";
+
+  src = fetchFromGitHub {
+    owner = "abrudz";
+    repo = "APL386";
+    rev = "6332c9dbb588946a0e8c9d7984dd0c003eeea266";
+    sha256 = "sha256-oHk4e7NRgAjGtZzQmZToYz7wCZETaj7/yRwZMeeYF2M=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 APL386.ttf -t $out/share/fonts/apl386
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "APL385 Unicode font evolved ";
+    homepage = "https://github.com/abrudz/APL386";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ buffet ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d595b9d8fc33..355be583fed8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -192,6 +192,8 @@ with pkgs;
     meta.platforms = lib.platforms.linux;
   } ../build-support/setup-hooks/auto-patchelf.sh;
 
+  apl386 = callPackage ../data/fonts/apl386 { };
+
   appflowy = callPackage ../applications/office/appflowy { };
 
   appimageTools = callPackage ../build-support/appimage {
