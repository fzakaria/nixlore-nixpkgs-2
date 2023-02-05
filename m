From: "MaximilianGaedig" <mg@maximiliangaedig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nonicons: init at v0.0.16
Date: Sun, 05 Feb 2023 13:36:28 +0000
Message-ID: <214747.patch.a45a61cd3603@nixpkgs.nixlore.dev>
In-Reply-To: <214747@nixpkgs.nixlore.dev>
References: <214747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214747/commits/a45a61cd36036016f042db33f7f2fbf809da22e8
X-GitHub-Login: MaximilianGaedig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  7 +++++++
 pkgs/data/fonts/nonicons/default.nix | 30 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 +++-
 3 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/data/fonts/nonicons/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 82916749f9a4..f0475de67b26 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9235,6 +9235,13 @@
     githubId = 1187050;
     name = "Maximilian Huber";
   };
+  maximiliangaedig = {
+    email = "mg@maximiliangaedig.com";
+    github = "MaximilianGaedig";
+    githubId = 38767445;
+    name = "Maximilian Gaedig";
+    matrix = "@mg:maximiliangaedig.com";
+  };
   maximsmol = {
     email = "maximsmol@gmail.com";
     github = "maximsmol";
diff --git a/pkgs/data/fonts/nonicons/default.nix b/pkgs/data/fonts/nonicons/default.nix
new file mode 100644
index 000000000000..d62328f39c46
--- /dev/null
+++ b/pkgs/data/fonts/nonicons/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "nonicons";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "yamatsum";
+    repo = "nonicons";
+    rev = "df0c8daa5d22dfef518264a243eb1fc99a10c10d";
+    sha256 = "sha256:uxG7P4rd9bhm7YqsUWCy2blv/ylXzJOnzbsudhdkS08=";
+  };
+
+  # only extract the variable font because everything else is a duplicate
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/nonicons.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/yamatsum/nonicons";
+    description = "A set of SVG icons representing programming languages, designing & development tools";
+    license = licenses.mit;
+    maintainers = with maintainers; [ maximiliangaedig ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29b02a714f17..353bf5a88525 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27463,7 +27463,9 @@ with pkgs;
   netease-cloud-music-gtk = callPackage ../applications/audio/netease-cloud-music-gtk {
     inherit (darwin.apple_sdk.frameworks) Foundation SystemConfiguration;
   };
-
+  
+  nonicons = callPackage ../data/fonts/nonicons { };
+  
   nordic = callPackage ../data/themes/nordic { };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
