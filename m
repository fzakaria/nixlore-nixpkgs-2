From: "tandy1000" <TANDY1000@COCK.LI>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use selenium registry which has experimental arm images These images are built here: https://github.com/seleniumhq-community/docker-seleniarm
Date: Sun, 12 Mar 2023 22:59:28 +0000
Message-ID: <220907.patch.4c43b46098a4@nixpkgs.nixlore.dev>
In-Reply-To: <220907@nixpkgs.nixlore.dev>
References: <220907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220907/commits/4c43b46098a4993e9a3c4531dc096b63e23df3a4
X-GitHub-Login: tandy-1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/changedetection-io.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index bbf4c2aed186..b5ec24c6754e 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -175,7 +175,7 @@ in
       oci-containers.containers = lib.mkMerge [
         (mkIf cfg.webDriverSupport {
           changedetection-io-webdriver = {
-            image = "selenium/standalone-chrome";
+            image = "seleniarm/standalone-chrome";
             environment = {
               VNC_NO_PASSWORD = "1";
               SCREEN_WIDTH = "1920";
