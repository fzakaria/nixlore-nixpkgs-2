From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: detail the format of preferences
Date: Tue, 10 Oct 2023 12:26:10 +0000
Message-ID: <260204.patch.130ed284d783@nixpkgs.nixlore.dev>
In-Reply-To: <260204@nixpkgs.nixlore.dev>
References: <260204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260204/commits/130ed284d7835062bc7234d7198324eb5f9b6aeb
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 8229affb1ad9..b041e1d072b0 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -118,8 +118,15 @@ in
         Some of these might be able to be configured more ergonomically
         using policies.
 
+        See [here](https://mozilla.github.io/policy-templates/#preferences) for allowed preferences.
+
         ${organisationInfo}
       '';
+      example = lib.literalExpression ''
+        {
+          "browser.tabs.tabmanager.enabled" = false;
+        }
+      '';
     };
 
     preferencesStatus = lib.mkOption {
