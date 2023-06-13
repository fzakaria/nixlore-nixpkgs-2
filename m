From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] slipstream: run {pre,post}Install hooks
Date: Tue, 13 Jun 2023 23:17:22 +0000
Message-ID: <237651.patch.d2891886e261@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/d2891886e261dd9f95ac4d532112f1279e445ffd
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/slipstream/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
index 549aa075a84c..c68f7dd94612 100644
--- a/pkgs/tools/games/slipstream/default.nix
+++ b/pkgs/tools/games/slipstream/default.nix
@@ -19,6 +19,8 @@ mavenWithJdk.buildMavenPackage rec {
   nativeBuildInputs = [ mavenWithJdk makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/java
     install -Dm644 target/ftl-mod-manager-${version}.jar $out/share/java
     install -Dm644 target/modman.jar $out/share/java
@@ -26,6 +28,8 @@ mavenWithJdk.buildMavenPackage rec {
     makeWrapper ${wrapper} $out/bin/${pname} \
       --suffix PATH : ${lib.makeBinPath [ jdk ]} \
       --set jar_file "$out/share/java/modman.jar"
+
+    runHook postInstall
   '';
 
   wrapper = ./wrapper.sh;
