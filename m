From: "Jason Pickens" <jasonpickensnz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker-desktop: init at version 4.6.1
Date: Wed, 23 Mar 2022 03:55:05 +0000
Message-ID: <165363.patch.914689e0cb5e@nixpkgs.nixlore.dev>
In-Reply-To: <165363@nixpkgs.nixlore.dev>
References: <165363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165363/commits/914689e0cb5e9ef84a8d7efcb69200b8fcfc5109
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker-desktop/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/virtualization/docker-desktop/default.nix

diff --git a/pkgs/applications/virtualization/docker-desktop/default.nix b/pkgs/applications/virtualization/docker-desktop/default.nix
new file mode 100644
index 000000000000..6c012d355d14
--- /dev/null
+++ b/pkgs/applications/virtualization/docker-desktop/default.nix
@@ -0,0 +1,47 @@
+{ fetchurl, lib, stdenvNoCC, undmg }:
+
+let
+  # https://desktop.docker.com/mac/main/amd64/appcast.xml
+  # https://desktop.docker.com/mac/main/arm64/appcast.xml
+  version = "4.6.1";
+  buildNumber = "76265";
+  sources = {
+    x86_64-darwin = {
+      url = "https://desktop.docker.com/mac/main/amd64/${buildNumber}/Docker.dmg";
+      sha256 = "sha256-KMs3uFfDt1Guj695aBGmi2fmKfm+Scwszja8FRQsYvA=";
+    };
+    aarch64-darwin = {
+      url = "https://desktop.docker.com/mac/main/arm64/${buildNumber}/Docker.dmg";
+      sha256 = "sha256-q/gauZMB4a8OaqlmveLLMPK7arU30VpCy9SrbmpaPZ0=";
+    };
+  };
+in stdenvNoCC.mkDerivation {
+  inherit version;
+
+  pname = "docker-desktop";
+
+  src = fetchurl sources.${stdenvNoCC.hostPlatform.system};
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications"
+    cp -r 'Docker.app' "$out/Applications"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Docker Desktop – the fastest way to containerize applications.";
+    homepage = "https://www.docker.com/products/docker-desktop/";
+    license = {
+      fullName = "Docker Subscription Service Agreement";
+      url = "https://www.docker.com/legal/docker-software-end-user-license-agreement/";
+      free = false;
+    };
+    maintainers = with lib.maintainers; [ steinybot ];
+    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14b813124822..c8ab5419966b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25265,6 +25265,8 @@ with pkgs;
 
   docker-credential-helpers = callPackage ../tools/admin/docker-credential-helpers { };
 
+  docker-desktop = callPackage ../applications/virtualization/docker-desktop { };
+
   doodle = callPackage ../applications/search/doodle { };
 
   dr14_tmeter = callPackage ../applications/audio/dr14_tmeter { };
