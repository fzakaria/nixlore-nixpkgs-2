From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/privacyidea: fix manual build
Date: Thu, 06 Oct 2022 10:10:56 +0000
Message-ID: <194738.patch.15914eba855c@nixpkgs.nixlore.dev>
In-Reply-To: <194738@nixpkgs.nixlore.dev>
References: <194738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194738/commits/15914eba855c306a397595b83810d9894c34f41b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/privacyidea.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
index f8f97a88d2fc..e446e606cad8 100644
--- a/nixos/modules/services/security/privacyidea.nix
+++ b/nixos/modules/services/security/privacyidea.nix
@@ -185,7 +185,7 @@ in
       };
 
       tokenjanitor = {
-        enable = mkEnableOption "automatic runs of the token janitor";
+        enable = mkEnableOption (lib.mdDoc "automatic runs of the token janitor");
         interval = mkOption {
           default = "quarterly";
           type = types.str;
