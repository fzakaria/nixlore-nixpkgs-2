From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] nixos/services/search/hound: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:20 +0000
Message-ID: <243023.patch.3bf4ccba958d@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/3bf4ccba958d73881686a4d29c220b374683f033
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/hound.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
index e3f9c8da3752..2986b33e991b 100644
--- a/nixos/modules/services/search/hound.nix
+++ b/nixos/modules/services/search/hound.nix
@@ -93,7 +93,7 @@ in {
       configFile = pkgs.writeTextFile {
         name = "hound.json";
         text = cfg.config;
-        checkPhase = ''
+        derivationArgs.installCheckPhase = ''
           # check if the supplied text is valid json
           ${lib.getExe pkgs.jq} . $target > /dev/null
         '';
