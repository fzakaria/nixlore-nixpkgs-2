From: =?utf-8?q?Micha=C5=82_Grygierzec?= <61136584+lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Refactor domain name assertion
Date: Sat, 30 Sep 2023 14:07:40 +0000
Message-ID: <258199.patch.614350d2b917@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/614350d2b917761f4989e386ed3ea31ff5934f36
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Less indirection, improve readability

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/tests/hostname.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 007a191e96c0..8c597d122035 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -43,7 +43,8 @@ let
 
         # The FQDN, domain name, and hostname detection should work as expected:
         assert "${hostName}" == machine.succeed("hostname").strip()
-        assert "${optionalString (domain != null) domain}" == machine.succeed("domainname").replace(emptyDomainNamePlaceholder, "").strip()
+        domain = "${if (domain == null) then "(none)" else domain}"
+        assert machine.succeed("domainname").strip() == domain
 
         assert (
             "${hostName}"
