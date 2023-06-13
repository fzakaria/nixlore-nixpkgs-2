From: "Alex Auvolat" <alex@adnab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgautomesh: clearer documentation for `gossip_secret_file`
Date: Tue, 13 Jun 2023 08:05:06 +0000
Message-ID: <237507.patch.bbd4ce7d5e33@nixpkgs.nixlore.dev>
In-Reply-To: <237507@nixpkgs.nixlore.dev>
References: <237507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237507/commits/bbd4ce7d5e33e678f85475970985339651273cdc
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wgautomesh.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
index 7549d82eae0b..094281403f73 100644
--- a/nixos/modules/services/networking/wgautomesh.nix
+++ b/nixos/modules/services/networking/wgautomesh.nix
@@ -35,8 +35,10 @@ in
     gossipSecretFile = mkOption {
       type = types.path;
       description = mdDoc ''
-        File containing the shared secret key to use for gossip encryption.
-        Required if `enableGossipEncryption` is set.
+        File containing the gossip secret, a shared secret key to use for gossip
+        encryption.  Required if `enableGossipEncryption` is set.  This file
+        may contain any arbitrary-length utf8 string.  To generate a new gossip
+        secret, use a command such as `openssl rand -base64 32`.
       '';
     };
     enablePersistence = mkOption {
