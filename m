From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/tests/networking/dhcpDefault: actually use networkd for client
Date: Tue, 05 Apr 2022 10:51:49 +0000
Message-ID: <167327.patch.b08a06859c61@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327/commits/b08a06859c615a920b91b05b52b5765ca8368b71
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
index 84693ee780c4..2cc1e9b0942c 100644
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -145,6 +145,7 @@ let
       nodes.client = { lib, ... }: {
         # Disable test driver default config
         networking.interfaces = lib.mkForce {};
+        networking.useNetworkd = networkd;
         virtualisation.vlans = [ 1 ];
       };
       testScript = ''
