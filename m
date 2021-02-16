From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] nixos/sourcehut: remove superfluous key
Date: Tue, 16 Feb 2021 00:38:37 +0000
Message-ID: <113244.patch.033ab36115de@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/033ab36115dea8fe94c3a8f39710e8dd7295208a
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 1b479bff545f..7b35153936de 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -118,12 +118,6 @@ in
   config = mkIf cfg.enable {
     assertions =
       [
-        {
-          assertion = with cfgIni."sr.ht"; private-key != null && stringLength private-key == 44;
-          message = "sr.ht's private key must be defined and of a 44 byte length.";
-        }
-
-        # Is it always 44 characters...? At least from the times I've generated one...
         {
           assertion = with cfgIni.webhooks; private-key != null && stringLength private-key == 44;
           message = "The webhook's private key must be defined and of a 44 byte length.";
