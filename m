From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] colloid: init at 2022-05-15
Date: Sat, 14 May 2022 22:48:23 +0000
Message-ID: <173069.patch.d8d75bd87fe4@nixpkgs.nixlore.dev>
In-Reply-To: <173069@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069/commits/d8d75bd87fe46e9c2a17cc5228b0c599366e1b5c
X-GitHub-Login: cirkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      |  7 ++++
 pkgs/data/themes/colloid/default.nix | 62 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 +
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/data/themes/colloid/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5e5f37dadf1..9e50d6395d09 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14542,4 +14542,11 @@
     github = "bryanhonof";
     githubId = 5932804;
   };
+  cirkku = {
+    name = "cirkku";
+    email = "cirkkuk@users.noreply.github.com";
+    github = "cirkku";
+    githubId = 81242398;
+  };
+
 }
diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
new file mode 100644
index 000000000000..aaec03a7f85b
--- /dev/null
+++ b/pkgs/data/themes/colloid/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gtk3
+, gnome-themes-extra
+, gtk-engine-murrine
+, sassc
+, tweaks ? [ ] 
+, jdupes
+}:
+let
+  validTweaks = [ "compact" "nord" "rimless" "normal" "dracula" ];
+  unknownTweaks = lib.subtractLists validTweaks tweaks;
+in
+  assert lib.assertMsg (unknownTweaks == [ ]) ''
+    You entered wrong tweaks: ${toString unknownTweaks}
+    Valid tweaks are: ${toString validTweaks}
+  '';
+
+  stdenvNoCC.mkDerivation rec {
+    pname = "Colloid-gtk-theme";
+    version = "2022-05-15";
+
+    src = fetchFromGitHub {
+      owner = "vinceliuice";
+      repo = pname;
+      rev = "release_${version}";
+      sha256 = "1fbj9c3n749na214b707xyh3ya9fw57q80g0xllgj36fgzy06h13";
+      name = "pname";
+      };
+
+  nativeBuildInputs = [ jdupes sassc ];
+  buildInputs = [ gnome-themes-extra ];
+  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+  preInstall = ''
+    mkdir -p $out/share/themes
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    
+    HOME=./tmp
+    bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    jdupes -L -r $out/share
+    rm -rf ./tmp
+  '';
+
+
+  meta = with lib; {
+    description = "Gtk MacOS and Nord inspired gtk theme";
+    homepage = "https://github.com/vinceliuice/Colloid-gtk-theme";
+    license = licenses.gpl3Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ cirkku ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bd1d924d514..eaa18e6a8b17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24596,6 +24596,8 @@ with pkgs;
 
   nordic = callPackage ../data/themes/nordic { };
 
+  colloid = callPackage ../data/themes/colloid { };
+
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
 
   nordzy-icon-theme = callPackage ../data/icons/nordzy-icon-theme { };
