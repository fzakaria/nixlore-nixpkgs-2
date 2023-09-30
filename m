From: =?utf-8?q?Micha=C5=82_Grygierzec?= <michal.grygierzec@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Add comment explaining the placeholder
Date: Sat, 30 Sep 2023 14:07:39 +0000
Message-ID: <258199.patch.13fe53e811c9@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/13fe53e811c9e93c7085892aee0b29f7e44354a7
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index d23ccf4ec1bd..007a191e96c0 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -38,6 +38,7 @@ let
         # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
         assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
 
+        # This is returned by net tools (hostname, domainname) when domain is missing
         emptyDomainNamePlaceholder="(none)"
 
         # The FQDN, domain name, and hostname detection should work as expected:
