From: "Bryce Berger" <bryce.z.berger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimix-cursor-theme: init at 2020-02-24
Date: Sun, 02 Jul 2023 07:20:18 +0000
Message-ID: <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
In-Reply-To: <241054@nixpkgs.nixlore.dev>
References: <241054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241054/commits/ee4d4f60136169ceba1d58a93a5cb08119a8cf13
X-GitHub-Login: bryceberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../data/icons/vimix-cursor-theme/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/data/icons/vimix-cursor-theme/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e274c51c7346..4e75bd28bb45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2416,6 +2416,12 @@
     github = "bryanhonof";
     githubId = 5932804;
   };
+  bryceberger = {
+    name = "Bryce Berger";
+    email = "bryce.z.berger@gmail.com";
+    github = "bryceberger";
+    githubId = 9222441;
+  };
   bsima = {
     email = "ben@bsima.me";
     github = "bsima";
diff --git a/pkgs/data/icons/vimix-cursor-theme/default.nix b/pkgs/data/icons/vimix-cursor-theme/default.nix
new file mode 100644
index 000000000000..de00e429c160
--- /dev/null
+++ b/pkgs/data/icons/vimix-cursor-theme/default.nix
@@ -0,0 +1,34 @@
+{ stdenvNoCC
+, fetchFromGitHub
+, lib
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "vimix-cursor-theme";
+  version = "2020-02-24";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "Vimix-cursors";
+    rev = finalAttrs.version;
+    sha256 = "sha256-TfcDer85+UOtDMJVZJQr81dDy4ekjYgEvH1RE1IHMi4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/icons/Vimix{,-white}-cursors
+    cp -r dist/{cursors,index.theme} $out/share/icons/Vimix-cursors
+    cp -r dist-white/{cursors,index.theme} $out/share/icons/Vimix-white-cursors
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An x-cursor theme inspired by Materia design and based on caitaine-cursors";
+    homepage = "https://github.com/vinceliuice/Vimix-cursors";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      bryceberger
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd22a2c7655c..5ef40cad4d06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29522,6 +29522,8 @@ with pkgs;
 
   victor-mono = callPackage ../data/fonts/victor-mono { };
 
+  vimix-cursor-theme = callPackage ../data/icons/vimix-cursor-theme { };
+
   vimix-gtk-themes = callPackage ../data/themes/vimix {
     inherit (gnome) gnome-shell;
   };
