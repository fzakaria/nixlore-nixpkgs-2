From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] nixosTests.hostname: Fix warning
Date: Mon, 06 Jun 2022 14:17:06 +0000
Message-ID: <176557.patch.67039d46bd9c@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/67039d46bd9c20e4283518af76379ae1a39ee61a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 3727c01e6f44..b8aaf7ffb5e1 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -38,7 +38,7 @@ in
     machine.wait_for_unit("network-online.target")
 
     # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
-    assert "${getStr nodes.machine.config.networking.fqdn}" == "${getStr fqdnOrNull}"
+    assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
 
     # The FQDN, domain name, and hostname detection should work as expected:
     assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
