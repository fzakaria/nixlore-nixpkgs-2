From: =?utf-8?q?Micha=C5=82_Grygierzec?= <michal.grygierzec@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Remove unused field from awk print
Date: Sat, 30 Sep 2023 14:07:37 +0000
Message-ID: <258199.patch.670de0b532d1@nixpkgs.nixlore.dev>
In-Reply-To: <258199@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199/commits/670de0b532d18d8739cf84202c80f139d8a6d421
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 93fafdab037e..8a11962c5ba7 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -62,7 +62,7 @@ let
         fqdn_or_host = "${hostName}${optionalString (domain != null) ".${domain}"}"
         assert (
             fqdn_or_host
-            == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2,$3}'").strip()
+            == machine.succeed("getent hosts 127.0.0.2 | awk '{print $2}'").strip()
         )
       '';
     };
