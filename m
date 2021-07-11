From: "heroku-miraheze" <joaquinito2051@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] BiglyBT: init at v2.8.0.0
Date: Sun, 11 Jul 2021 08:51:02 +0000
Message-ID: <129916.patch.b2da4d87969a@nixpkgs.nixlore.dev>
In-Reply-To: <129916@nixpkgs.nixlore.dev>
References: <129916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129916/commits/b2da4d87969a78e45507351b38cb6f78710455c3
X-GitHub-Login: joaquinito2048
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../networking/p2p/biglybt/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/biglybt/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ef102e3a7a3d..a6086eb0a09d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5017,6 +5017,12 @@
     githubId = 1102396;
     name = "Jussi Maki";
   };
+  joaquinito2051 = {
+    email = "info@joaquinito01.com";
+    github = "heroku-miraheze";
+    githubId = 61781343;
+    name = "Joaquín Rufo Gutierrez";
+  };
   jobojeha = {
     email = "jobojeha@jeppener.de";
     github = "jobojeha";
diff --git a/pkgs/applications/networking/p2p/biglybt/default.nix b/pkgs/applications/networking/p2p/biglybt/default.nix
new file mode 100644
index 000000000000..36b678744c8a
--- /dev/null
+++ b/pkgs/applications/networking/p2p/biglybt/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchsvn, jdk, jre, ant, swt, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "BiglyBT";
+  version = "v2.8.0.0";
+
+    src = fetchFromGitHub {
+      owner = "BiglySoftware";
+      repo = "BiglyBT";
+      rev = "v2.8.0.0";
+      sha256 = "c05b488fcc48e98a568813f82a39b1a596efababadc77ca443e7f7a1007252f5";
+    };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jdk ant ];
+
+  buildPhase = "ant";
+
+  installPhase = ''
+    install -D dist/BiglyBT_0000-00.jar $out/share/java/BiglyBT_${version}-00.jar
+    makeWrapper ${jre}/bin/java $out/bin/biglybt \
+      --add-flags "-Xmx256m -Djava.library.path=${swt}/lib -cp $out/share/java/BiglyBT_${version}-00.jar:${swt}/jars/swt.jar org.gudy.azureus2.ui.swt.Main"
+  '';
+
+  meta = with lib; {
+    description = "Torrent client";
+    homepage = "http://www.biglybt.com";
+    license = licenses.unfree;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ joaquinito2051 ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ca6d840318f..20e14e8639ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1979,6 +1979,8 @@ in
 
   bfetch = callPackage ../tools/misc/bfetch { };
 
+  biglybt = callPackage ../applications/networking/p2p/biglybt { };
+
   bless = callPackage ../applications/editors/bless { };
 
   blink1-tool = callPackage ../tools/misc/blink1-tool { };
