From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mautrix-facebook: create group
Date: Fri, 05 Aug 2022 17:08:23 +0000
Message-ID: <185280.patch.454fc0a585cd@nixpkgs.nixlore.dev>
In-Reply-To: <185280@nixpkgs.nixlore.dev>
References: <185280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185280/commits/454fc0a585cd37d9eb80ee563d18038d5618dde2
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we get a warning when applying the config.
---
 nixos/modules/services/matrix/mautrix-facebook.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/matrix/mautrix-facebook.nix b/nixos/modules/services/matrix/mautrix-facebook.nix
index dfdf6e250215..6094e0e7413b 100644
--- a/nixos/modules/services/matrix/mautrix-facebook.nix
+++ b/nixos/modules/services/matrix/mautrix-facebook.nix
@@ -116,6 +116,8 @@ in {
   };
 
   config = mkIf cfg.enable {
+    users.groups.mautrix-facebook = {};
+
     users.users.mautrix-facebook = {
       group = "mautrix-facebook";
       isSystemUser = true;
