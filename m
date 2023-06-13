From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] slipstream: remove debug statement
Date: Tue, 13 Jun 2023 23:17:27 +0000
Message-ID: <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/a103593b3bb84fdfd5185eeb5efa27f51ae6116b
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/slipstream/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
index 3c9837d424b5..6a41cd6b52db 100644
--- a/pkgs/tools/games/slipstream/default.nix
+++ b/pkgs/tools/games/slipstream/default.nix
@@ -31,7 +31,6 @@ mavenWithJdk.buildMavenPackage rec {
     # we need the mods directory to be writable.
     # see: https://github.com/Vhati/Slipstream-Mod-Manager/blob/85cad4ffbef8583d908b189204d7d22a26be43f8/src/main/java/net/vhati/modmanager/cli/SlipstreamCLI.java#L105
     makeWrapper ${jdk}/bin/java $out/bin/${pname} \
-      --run 'echo $XDG_DATA_HOME > $HOME/debug' \
       --run '_dir="''${XDG_DATA_HOME:-$HOME/.local/share}/slipstream"' \
       --run 'mkdir -p $_dir/{mods,backup}' \
       --run 'cd $_dir' \
