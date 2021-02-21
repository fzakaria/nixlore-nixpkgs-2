From: "Rpgwaiter" <rpgwaiter+git@based.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberpunk-neon: init at b4b293c
Date: Sun, 21 Feb 2021 16:50:48 +0000
Message-ID: <113928.patch.8dc155570771@nixpkgs.nixlore.dev>
In-Reply-To: <113928@nixpkgs.nixlore.dev>
References: <113928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113928/commits/8dc1555707711809a08424982aa12bf0838d4d76
X-GitHub-Login: rpgwaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ++++
 pkgs/data/themes/cyberpunk-neon/default.nix | 38 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/data/themes/cyberpunk-neon/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7024b0089b19..6ae52d82ca84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8097,6 +8097,12 @@
     githubId = 592876;
     name = "Robert W. Pearce";
   };
+  rpgwaiter = {
+    email = "rpgwaiter+nix@based.zone";
+    github = "rpgwaiter";
+    githubId = 	12245941;
+    name = "Rpgwaiter";
+  };
   rprospero = {
     email = "rprospero+nix@gmail.com";
     github = "rprospero";
diff --git a/pkgs/data/themes/cyberpunk-neon/default.nix b/pkgs/data/themes/cyberpunk-neon/default.nix
new file mode 100644
index 000000000000..719ff819f053
--- /dev/null
+++ b/pkgs/data/themes/cyberpunk-neon/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+    pname = "cyberpunk-neon";
+    version = "b4b293c";
+
+    src = fetchFromGitHub {
+        owner = "Roboron3042";
+        repo = "Cyberpunk-Neon";
+        rev = version;
+        sha256 = "sha256-yqr4xga4hzd+BJpEECPK0xQDP3CjABfJISQS684SbwM=";
+    };
+
+    dontBuild = true;
+
+    installPhase = ''
+        # gtk
+        mkdir -p $out/share/themes
+        tar xzf gtk/materia-cyberpunk-neon.tar.gz -C $out/share/themes/
+        tar xzf gtk/arc-cyberpunk-neon.tar.gz -C $out/share/themes/
+        
+        # kde
+        mkdir -p $out/share/color-schemes
+        cp kde/cyberpunk-neon.colors $out/share/color-schemes/
+        # terminal
+        mkdir -p $out/share/konsole
+        cp terminal/konsole/cyberpunk-neon.colorscheme $out/share/konsole
+        mkdir -p $out/share/tilix/schemes
+        cp terminal/tilix/cyberpunk-neon.json $out/share/tilix/schemes
+    '';
+
+    meta = with stdenv.lib; {
+        description = "Theme for GTK, plasma, konsole and tilix ";
+        license = licenses.cc-by-sa-40;
+        platforms = platforms.unix;
+        maintainers = [ maintainers.rpgwaiter ];
+    };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8403e1a925b2..6383e1260a6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20367,6 +20367,8 @@ in
 
   crimson = callPackage ../data/fonts/crimson {};
 
+  cyberpunk-neon = callPackage ../data/themes/cyberpunk-neon {};
+
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts {});
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
