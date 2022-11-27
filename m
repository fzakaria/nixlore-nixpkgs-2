From: "Gerd Flaig" <gefla@pond.sub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use file sink encoding `json`
Date: Sun, 27 Nov 2022 19:26:21 +0000
Message-ID: <203328.patch.47c143ae9b44@nixpkgs.nixlore.dev>
In-Reply-To: <203328@nixpkgs.nixlore.dev>
References: <203328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203328/commits/47c143ae9b44aa3fa0b222a4bb413e22ba9347bc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encoding ndjson isn't supported in recent versions.

(cherry picked from commit f7860db91e4fb841c093971461c531c5d6ca2d14)
---
 nixos/tests/vector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/vector.nix b/nixos/tests/vector.nix
index ecf94e33ff17..9309f6a14dd7 100644
--- a/nixos/tests/vector.nix
+++ b/nixos/tests/vector.nix
@@ -21,7 +21,7 @@ with pkgs.lib;
               type = "file";
               inputs = [ "journald" ];
               path = "/var/lib/vector/logs.log";
-              encoding = { codec = "ndjson"; };
+              encoding = { codec = "json"; };
             };
           };
         };
