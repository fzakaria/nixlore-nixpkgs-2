From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/38] nixos/testing/network.nix: Avoid deprecated .config
Date: Fri, 16 Sep 2022 18:44:39 +0000
Message-ID: <191540.patch.124b0c4abcd4@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/124b0c4abcd4ee093c7cee95f36f576bc6abffa5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/network.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index e0446846fb09..dfdd9b8314a2 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -38,7 +38,7 @@ let
               # virtualisation.vlans option).
               networking.extraHosts = flip concatMapStrings machines
                 (m':
-                  let config = (getAttr m' nodes).config; in
+                  let config = getAttr m' nodes; in
                   optionalString (config.networking.primaryIPAddress != "")
                     ("${config.networking.primaryIPAddress} " +
                       optionalString (config.networking.domain != null)
