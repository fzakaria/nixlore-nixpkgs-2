From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/matomo: /share -> /share/matomo
Date: Sat, 12 Feb 2022 11:08:21 +0000
Message-ID: <159509.patch.d9b16d96f711@nixpkgs.nixlore.dev>
In-Reply-To: <159509@nixpkgs.nixlore.dev>
References: <159509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159509/commits/d9b16d96f711805cb1e7d52d75f6145bf561a1a3
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/matomo.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 8589b04e5111..f1c13e693e4a 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -208,7 +208,7 @@ in {
         # Use User-Private Group scheme to protect Matomo data, but allow administration / backup via 'matomo' group
         # Copy config folder
         chmod g+s "${dataDir}"
-        cp -r "${cfg.package}/share/config" "${dataDir}/"
+        cp -r "${cfg.package}/share/matomo/config" "${dataDir}/"
         mkdir -p "${dataDir}/misc"
         chmod -R u+rwX,g+rwX,o-rwx "${dataDir}"
 
@@ -295,7 +295,7 @@ in {
       "${cfg.hostname}" = mkMerge [ cfg.nginx {
         # don't allow to override the root easily, as it will almost certainly break Matomo.
         # disadvantage: not shown as default in docs.
-        root = mkForce "${cfg.package}/share";
+        root = mkForce "${cfg.package}/share/matomo";
 
         # define locations here instead of as the submodule option's default
         # so that they can easily be extended with additional locations if required
