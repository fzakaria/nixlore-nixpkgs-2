From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: fix test
Date: Tue, 05 Apr 2022 03:30:39 +0000
Message-ID: <167270.patch.0555c738b534@nixpkgs.nixlore.dev>
In-Reply-To: <167270@nixpkgs.nixlore.dev>
References: <167270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167270/commits/0555c738b534d715e83dd5c74c5a5e4e862be365
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The accept policies checkbox is no longer present on the user creation
screen.
---
 nixos/tests/vaultwarden.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 56f1d245d505..814d8d7c0ab3 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -113,7 +113,6 @@ let
                   driver.find_element_by_css_selector('input#masterPasswordRetype').send_keys(
                     '${userPassword}'
                   )
-                  driver.find_element_by_css_selector('input#acceptPolicies').click()
 
                   driver.find_element_by_xpath("//button[contains(., 'Submit')]").click()
 
