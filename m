From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] technic-launcher: init at 1.6.56
Date: Sat, 24 Jun 2023 22:37:06 +0000
Message-ID: <239652.patch.7b69bd9e45e3@nixpkgs.nixlore.dev>
In-Reply-To: <239652@nixpkgs.nixlore.dev>
References: <239652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239652/commits/7b69bd9e45e376f0ef4ac95a8c68d66467b7dbee
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/technic-launcher/default.nix | 54 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/games/technic-launcher/default.nix

diff --git a/pkgs/games/technic-launcher/default.nix b/pkgs/games/technic-launcher/default.nix
new file mode 100644
index 000000000000..318e0e4880da
--- /dev/null
+++ b/pkgs/games/technic-launcher/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, fetchFromGitHub
+, jre
+, maven
+, makeWrapper
+, openjdk
+, xdg-utils
+}:
+
+let
+  version = "1.6.56";
+  src = fetchFromGitHub {
+    owner = "TechnicPack";
+    repo = "LauncherV3";
+    rev = "2ea377bb81d6fe6a393c790fb659a134a571f03e";
+    hash = "sha256-4Bh0lzCZ5/GI/2QMOkawNx/9r2zp1JjCkKTjJCobLHA=";
+  };
+in
+maven.buildMavenPackage {
+  pname = "technic-launcher";
+  inherit version src;
+
+  mvnHash = "sha256-wtLX7lSaDu0WlcJIjARAdQMSmlWUnjrZLoCO+EGeJwQ=";
+
+  patchPhase = ''
+    # Hard-code xdg-open path
+    sed -i 's|ProcessBuilder("xdg-open", url)|ProcessBuilder("${xdg-utils}/bin/xdg-open", url)|g' src/main/java/net/technicpack/utilslib/DesktopUtils.java
+  '';
+
+  nativeBuildInputs = [ maven makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/java
+
+    mv target/launcher-*.jar $out/share/java/technic-launcher-${version}.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/technic-launcher \
+      --add-flags "-cp $out/share/java/technic-launcher-${version}.jar net.technicpack.launcher.LauncherMain"
+    chmod +x $out/bin/technic-launcher
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Custom Minecraft launcher that automatically downloads and updates modpacks";
+    homepage = "https://www.technicpack.net/download";
+    platforms = openjdk.meta.platforms;
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ tomodachi94 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a34c422a2382..845392619f4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33334,6 +33334,8 @@ with pkgs;
 
   tcping-go = callPackage ../applications/networking/tcping-go { };
 
+  technic-launcher = callPackage ../games/technic-launcher { };
+
   librep = callPackage ../development/libraries/librep { };
 
   rep-gtk = callPackage ../development/libraries/rep-gtk { };
