From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/matrix-appservice-irc: fix path to config.schema.yml
Date: Sun, 30 Jul 2023 00:10:48 +0000
Message-ID: <246116.patch.a8d84a91a3e3@nixpkgs.nixlore.dev>
In-Reply-To: <246116@nixpkgs.nixlore.dev>
References: <246116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246116/commits/a8d84a91a3e31d6f07a6e67c2210d960ef95b9a8
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

directory stucture of the package changed
---
 nixos/modules/services/matrix/appservice-irc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/appservice-irc.nix b/nixos/modules/services/matrix/appservice-irc.nix
index 5526df785c35..58940f95c2db 100644
--- a/nixos/modules/services/matrix/appservice-irc.nix
+++ b/nixos/modules/services/matrix/appservice-irc.nix
@@ -20,7 +20,7 @@ let
   } ''
     # The schema is given as yaml, we need to convert it to json
     python -c 'import json; import yaml; import sys; json.dump(yaml.safe_load(sys.stdin), sys.stdout)' \
-      < ${pkg}/lib/node_modules/matrix-appservice-irc/config.schema.yml \
+      < ${pkg}/libexec/matrix-appservice-irc/deps/matrix-appservice-irc/config.schema.yml \
       > config.schema.json
     python -m jsonschema config.schema.json -i $configPath
     cp "$configPath" "$out"
