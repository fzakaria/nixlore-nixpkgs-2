From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/tests/grafana: demonstrate how to use the file provider
Date: Wed, 02 Nov 2022 11:36:02 +0000
Message-ID: <199150.patch.febc8a43076c@nixpkgs.nixlore.dev>
In-Reply-To: <199150@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150/commits/febc8a43076c247beb3c868662a14cbb98b55f68
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's still a store path, but it's only for demonstration purposes.
Also we now have fewer warnings in the provision test.
---
 nixos/tests/grafana/provision/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
index 7ff7ed74a977..7ec1be6c4d1a 100644
--- a/nixos/tests/grafana/provision/default.nix
+++ b/nixos/tests/grafana/provision/default.nix
@@ -17,7 +17,7 @@ let
 
         security = {
           admin_user = "testadmin";
-          admin_password = "snakeoilpwd";
+          admin_password = "$__file{${pkgs.writeText "pwd" "snakeoilpwd"}}";
         };
       };
     };
