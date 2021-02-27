From: "Rpgwaiter" <rpgwaiter+git@based.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cyberpunk-neon: init at unstable-2021-02-02
Date: Sat, 27 Feb 2021 00:42:16 +0000
Message-ID: <114522.patch.9b5127408a01@nixpkgs.nixlore.dev>
In-Reply-To: <114522@nixpkgs.nixlore.dev>
References: <114522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114522/commits/9b5127408a01965c7616ae4301248f5bc0ce73fb
X-GitHub-Login: rpgwaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/cyberpunk-neon/default.nix | 39 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/themes/cyberpunk-neon/default.nix

diff --git a/pkgs/data/themes/cyberpunk-neon/default.nix b/pkgs/data/themes/cyberpunk-neon/default.nix
new file mode 100644
index 000000000000..0dbfab20839a
--- /dev/null
+++ b/pkgs/data/themes/cyberpunk-neon/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "cyberpunk-neon";
+  version = "unstable-2021-02-02";
+
+  src = fetchFromGitHub {
+    owner = "Roboron3042";
+    repo = "Cyberpunk-Neon";
+    rev = "b4b293c7de87688841d504cb9a983e67d97749f3";
+    sha256 = "sha256-yqr4xga4hzd+BJpEECPK0xQDP3CjABfJISQS684SbwM=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    # gtk
+    mkdir -p $out/share/themes
+    tar xzf gtk/materia-cyberpunk-neon.tar.gz -C $out/share/themes/
+    tar xzf gtk/arc-cyberpunk-neon.tar.gz -C $out/share/themes/
+
+    # kde
+    mkdir -p $out/share/color-schemes
+    cp kde/cyberpunk-neon.colors $out/share/color-schemes/
+
+    # terminal
+    mkdir -p $out/share/konsole
+    cp terminal/konsole/cyberpunk-neon.colorscheme $out/share/konsole
+    mkdir -p $out/share/tilix/schemes
+    cp terminal/tilix/cyberpunk-neon.json $out/share/tilix/schemes
+  '';
+
+  meta = with lib; {
+    description = "Themes for KDE Plasma, GTK, Telegram, Tilix, Vim, Zim and more.";
+    license = licenses.cc-by-sa-40;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.rpgwaiter ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c02f47f2a39e..2c8d6f5e0640 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20520,6 +20520,8 @@ in
 
   crimson = callPackage ../data/fonts/crimson {};
 
+  cyberpunk-neon = callPackage ../data/themes/cyberpunk-neon { };
+
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts {});
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
