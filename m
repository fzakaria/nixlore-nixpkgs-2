From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] slipstream: document slipstream weirdness
Date: Tue, 13 Jun 2023 23:17:25 +0000
Message-ID: <237651.patch.ae059c58a1fb@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/ae059c58a1fb991a719c6b9f3c91138e13c97f8a
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/slipstream/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
index 8559a3e37cd1..550b226a18ed 100644
--- a/pkgs/tools/games/slipstream/default.nix
+++ b/pkgs/tools/games/slipstream/default.nix
@@ -24,6 +24,12 @@ mavenWithJdk.buildMavenPackage rec {
     install -Dm644 target/ftl-mod-manager-${version}.jar $out/share/java
     install -Dm644 target/modman.jar $out/share/java
 
+    # slipstream is very finniky about having specific
+    # folders at startup, so wrapper creates them for it.
+    # this is because slipstream expects to be started from
+    # archive it comes from, but we can't do that since
+    # we need the mods directory to be writable.
+    # see: https://github.com/Vhati/Slipstream-Mod-Manager/blob/85cad4ffbef8583d908b189204d7d22a26be43f8/src/main/java/net/vhati/modmanager/cli/SlipstreamCLI.java#L105
     makeWrapper ${jdk}/bin/java $out/bin/${pname} \
       --run 'echo $XDG_DATA_HOME > $HOME/debug' \
       --run '_dir="''${XDG_DATA_HOME:-$HOME/.local/share}/slipstream"' \
