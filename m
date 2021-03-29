From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden_rs: Fix failing integration tests
Date: Mon, 29 Mar 2021 10:53:12 +0000
Message-ID: <117931.patch.4f4de201612f@nixpkgs.nixlore.dev>
In-Reply-To: <117931@nixpkgs.nixlore.dev>
References: <117931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117931/commits/4f4de201612f50ea6ed4c8cc8d06ef6d61097a53
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bitwarden.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/bitwarden.nix b/nixos/tests/bitwarden.nix
index 5345c7245d00..3813a1f70f96 100644
--- a/nixos/tests/bitwarden.nix
+++ b/nixos/tests/bitwarden.nix
@@ -113,6 +113,7 @@ let
                   driver.find_element_by_css_selector('input#masterPasswordRetype').send_keys(
                     '${userPassword}'
                   )
+                  driver.find_element_by_css_selector('input#acceptPolicies').click()
 
                   driver.find_element_by_xpath("//button[contains(., 'Submit')]").click()
 
