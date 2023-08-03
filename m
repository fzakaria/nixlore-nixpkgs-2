From: "Casey Ransom" <1957293+cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/parsedmarc: fix validation for smtp
Date: Thu, 03 Aug 2023 16:35:39 +0000
Message-ID: <246992.patch.8f07186bb340@nixpkgs.nixlore.dev>
In-Reply-To: <246992@nixpkgs.nixlore.dev>
References: <246992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246992/commits/8f07186bb340ba23e120806953ee9005fa5fe032
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the ini generator so that a list of emails is accepted.
---
 nixos/modules/services/monitoring/parsedmarc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index 44fc359b6a7d..a146e7ab9543 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -301,6 +301,7 @@ in
               description = lib.mdDoc ''
                 The addresses to send outgoing mail to.
               '';
+              apply = x: if x == [] then null else lib.concatStringsSep "," x;
             };
           };
 
