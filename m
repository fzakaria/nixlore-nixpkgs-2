From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/nomad: remove unnecessary open firewall ports
Date: Mon, 18 Jan 2021 13:42:40 +0000
Message-ID: <109761.patch.984c07d21c79@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/984c07d21c793d07d3d54994461406a6e6325b1c
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nomad.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/nomad.nix b/nixos/tests/nomad.nix
index de5b495b0b0d..849cade21802 100644
--- a/nixos/tests/nomad.nix
+++ b/nixos/tests/nomad.nix
@@ -8,11 +8,6 @@ import ./make-test-python.nix (
             address = "192.168.1.1";
             prefixLength = 16;
           }];
-
-          firewall = {
-            allowedTCPPorts = [ 4646 4647 4648 ];
-            allowedUDPPorts = [ 4646 4647 4648 ];
-          };
         };
 
         environment.etc."nomad.custom.json".source =
