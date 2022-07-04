From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/57] nixos/testing/network.nix: Avoid deprecated .config
Date: Mon, 04 Jul 2022 02:12:49 +0000
Message-ID: <180071.patch.9a77fec28bf1@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/9a77fec28bf14841db79c92f33369e4bc25b8cbd
X-GitHub-Login: andrew-hoff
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
