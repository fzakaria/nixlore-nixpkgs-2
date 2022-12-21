From: "williamvds" <william@williamvds.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soco-cli: Set correct mainProgram
Date: Wed, 21 Dec 2022 23:54:44 +0000
Message-ID: <207178.patch.1ec3fe7fb7cc@nixpkgs.nixlore.dev>
In-Reply-To: <207178@nixpkgs.nixlore.dev>
References: <207178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207178/commits/1ec3fe7fb7ccc35cceb9444ac6c3c9206b411878
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

soco-cli provides a `soco` and `sonos` command which refer to the same module:
https://github.com/avantrec/soco-cli/blob/49bc7df15f1eaca2a475a9e158574b324f417443/setup.py#L36

From the documentation `sonos` seems to be preferred. Set `mainProgram` so it
works with nix-shell etc.
---
 pkgs/tools/audio/soco-cli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/soco-cli/default.nix b/pkgs/tools/audio/soco-cli/default.nix
index 52614a8dc220..72e5323f60f3 100644
--- a/pkgs/tools/audio/soco-cli/default.nix
+++ b/pkgs/tools/audio/soco-cli/default.nix
@@ -37,5 +37,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/avantrec/soco-cli";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab ];
+    mainProgram = "sonos";
   };
 }
