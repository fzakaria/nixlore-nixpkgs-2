From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/rust-motd: .attrs.json -> "$NIX_ATTRS_JSON_FILE"
Date: Wed, 20 Sep 2023 23:08:19 +0000
Message-ID: <256407.patch.214cf0b9343d@nixpkgs.nixlore.dev>
In-Reply-To: <256407@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407/commits/214cf0b9343dc619a36aedd2320bb1d73915c6de
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way the derivation can also be built in a `nix-shell` where
`.attrs.json` isn't under "$NIX_BUILD_TOP".
---
 nixos/modules/programs/rust-motd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
index 3e3ce63ab212..8999e882d01a 100644
--- a/nixos/modules/programs/rust-motd.nix
+++ b/nixos/modules/programs/rust-motd.nix
@@ -28,7 +28,7 @@ let
       nativeBuildInputs = [ pkgs.remarshal pkgs.jq ];
     })
     ''
-      cat "$NIX_BUILD_TOP"/.attrs.json \
+      cat "$NIX_ATTRS_JSON_FILE" \
         | jq '${concatMapStringsSep " + " (key: ''."${key}"'') (attrNames orderedSections)}' \
         | json2toml /dev/stdin "$out"
     '';
