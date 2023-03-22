From: "vaci" <vaci@vaci.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aeron: dont append version number to jar file
Date: Wed, 22 Mar 2023 09:43:58 +0000
Message-ID: <222508.patch.551977de8cf3@nixpkgs.nixlore.dev>
In-Reply-To: <222508@nixpkgs.nixlore.dev>
References: <222508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222508/commits/551977de8cf3a359ca7ad752b148a44d8a36547a
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/aeron/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
index f0ba679c9628..08970afa7c65 100644
--- a/pkgs/servers/aeron/default.nix
+++ b/pkgs/servers/aeron/default.nix
@@ -92,12 +92,12 @@ in stdenv.mkDerivation {
     runHook preInstall
 
     mkdir --parents "$out/share/java"
-    ln --symbolic "${aeronAll.jar}" "$out/share/java/${pname}-all-${version}.jar"
-    ln --symbolic "${aeronArchive.jar}" "$out/share/java/${pname}-archive-${version}.jar"
-    ln --symbolic "${aeronClient.jar}" "$out/share/java/${pname}-client-${version}.jar"
-    ln --symbolic "${aeronCluster.jar}" "$out/share/java/${pname}-cluster-${version}.jar"
-    ln --symbolic "${aeronDriver.jar}" "$out/share/java/${pname}-driver-${version}.jar"
-    ln --symbolic "${aeronSamples.jar}" "$out/share/java/${pname}-samples-${version}.jar"
+    ln --symbolic "${aeronAll.jar}" "$out/share/java/${pname}-all.jar"
+    ln --symbolic "${aeronArchive.jar}" "$out/share/java/${pname}-archive.jar"
+    ln --symbolic "${aeronClient.jar}" "$out/share/java/${pname}-client.jar"
+    ln --symbolic "${aeronCluster.jar}" "$out/share/java/${pname}-cluster.jar"
+    ln --symbolic "${aeronDriver.jar}" "$out/share/java/${pname}-driver.jar"
+    ln --symbolic "${aeronSamples.jar}" "$out/share/java/${pname}-samples.jar"
 
     runHook postInstall
   '';
