From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/57] nixosTests.hostname: Fix warning
Date: Mon, 04 Jul 2022 02:13:06 +0000
Message-ID: <180071.patch.131cd48f0de5@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/131cd48f0de5931ca618bd2d51c1a17a7b1c3502
X-GitHub-Login: andrew-hoff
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
