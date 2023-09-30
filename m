From: =?utf-8?q?Micha=C5=82_Grygierzec?= <michal.grygierzec@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Extract empty domain placeholder to constant
Date: Sat, 30 Sep 2023 14:07:36 +0000
Message-ID: <258199.patch.f946b45863b5@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/f946b45863b55692223206d061551b7b6d9f5852
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index b23a7253e4b2..93fafdab037e 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -38,9 +38,11 @@ let
         # Test if NixOS computes the correct FQDN (either a FQDN or an error/null):
         assert "${getStr nodes.machine.networking.fqdn}" == "${getStr fqdnOrNull}"
 
+        emptyDomainNamePlaceholder="(none)"
+
         # The FQDN, domain name, and hostname detection should work as expected:
         assert "${hostName}" == machine.succeed("hostname --fqdn").strip()
-        assert "${optionalString (domain != null) domain}" == machine.succeed("hostname -y").replace("(none)", "").strip()
+        assert "${optionalString (domain != null) domain}" == machine.succeed("domainname").replace(emptyDomainNamePlaceholder, "").strip()
 
         assert (
             "${hostName}"
