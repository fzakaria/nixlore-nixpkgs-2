From: =?utf-8?q?Micha=C5=82_Grygierzec?= <61136584+lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Remove unused variable
Date: Sat, 30 Sep 2023 14:07:41 +0000
Message-ID: <258199.patch.976423b42ca3@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/976423b42ca3301e355e204022ba04c403ecc8c2
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/tests/hostname.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 8c597d122035..be19401df041 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -38,8 +38,6 @@ let
         # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
         assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
 
-        # This is returned by net tools (hostname, domainname) when domain is missing
-        emptyDomainNamePlaceholder="(none)"
 
         # The FQDN, domain name, and hostname detection should work as expected:
         assert "${hostName}" == machine.succeed("hostname").strip()
