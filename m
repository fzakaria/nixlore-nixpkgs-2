From: "Maximilian Huber" <gh@maxhbr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeplane: init at 1.8.11
Date: Sun, 21 Feb 2021 18:08:51 +0000
Message-ID: <113935.patch.1ee4be2377f5@nixpkgs.nixlore.dev>
In-Reply-To: <113935@nixpkgs.nixlore.dev>
References: <113935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113935/commits/1ee4be2377f5b62624e88043a194500b654d1f64
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freeplane is the more advanced and more actively developed successor of [freemind](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/freemind/default.nix).

- based on: https://github.com/NixOS/nixpkgs/pull/34752
- Development take place at  https://github.com/freeplane/freeplane

Signed-off-by: Maximilian Huber <gh@maxhbr.de>
---
 pkgs/applications/misc/freeplane/default.nix | 32 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/misc/freeplane/default.nix

diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
new file mode 100644
index 000000000000..1288cd56f4c9
--- /dev/null
+++ b/pkgs/applications/misc/freeplane/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchzip, makeWrapper, jre }:
+
+stdenv.mkDerivation rec {
+  pname = "freeplane";
+  version = "1.8.11";
+
+  src = fetchzip {
+    url = "https://sourceforge.net/projects/freeplane/files/freeplane%20stable/freeplane_bin-${version}.zip/download#freeplane_bin-${version}.zip";
+    sha256 = "tJyJ7LQoeEFakjOgOU6yUA8dlCuXSCvbUB+gRq4ElMw=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    cp -r * $out/share
+    makeWrapper $out/share/freeplane.sh $out/bin/freeplane \
+      --set JAVA_HOME "${jre}/lib/openjdk"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Mind-mapping software";
+    homepage = "https://www.freeplane.org/wiki/index.php/Home";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ maxhbr ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8403e1a925b2..15c27aa4daf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22426,6 +22426,8 @@ in
     jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
+  freeplane = callPackage ../applications/misc/freeplane { };
+
   freenet = callPackage ../applications/networking/p2p/freenet {
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
