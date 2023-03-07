From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.hostname: stop using deprecated nodes.machine.config
Date: Tue, 07 Mar 2023 12:32:01 +0000
Message-ID: <219979.patch.5566961d2e43@nixpkgs.nixlore.dev>
In-Reply-To: <219979@nixpkgs.nixlore.dev>
References: <219979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219979/commits/5566961d2e43a688b0892fafe6c0f65aea1bf6b5
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module argument `nodes.machine.config` is deprecated.
---
 nixos/tests/hostname.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 27265d195626..6122e2ffeb83 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -37,7 +37,7 @@ let
         machine.wait_for_unit("network-online.target")
 
         # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
-        assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
+        assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
 
         # The FQDN, domain name, and hostname detection should work as expected:
         assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
