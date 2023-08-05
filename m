From: =?utf-8?q?Jo=C3=A3o_Borges?= <rageknify@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/smartd: Fix mail recipient field
Date: Sat, 05 Aug 2023 19:12:35 +0000
Message-ID: <247376.patch.a53a73c74f0c@nixpkgs.nixlore.dev>
In-Reply-To: <247376@nixpkgs.nixlore.dev>
References: <247376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247376/commits/a53a73c74f0c835e0c19ab4582d3f96c1b376789
X-GitHub-Login: RageKnify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having undisclosed recipients results in emails being considered spam as mentioned in #192147, by instead identifying the recipient the emails are no longer considered spam
---
 nixos/modules/services/monitoring/smartd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 1e654cad5dd2..8b79ac0e0c1e 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -19,7 +19,7 @@ let
       {
       ${pkgs.coreutils}/bin/cat << EOF
       From: smartd on ${host} <${nm.sender}>
-      To: undisclosed-recipients:;
+      To: ${nm.recipient}
       Subject: $SMARTD_SUBJECT
 
       $SMARTD_FULLMESSAGE
