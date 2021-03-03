From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/privoxy: set temporary directory
Date: Wed, 03 Mar 2021 17:27:01 +0000
Message-ID: <115005.patch.8e21a1c51bbc@nixpkgs.nixlore.dev>
In-Reply-To: <115005@nixpkgs.nixlore.dev>
References: <115005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115005/commits/8e21a1c51bbcdddd001c60cf9ea3975b2e317bbe
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for working external filters, otherwise privoxy will fail
without a clear error message.
---
 nixos/modules/services/networking/privoxy.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/privoxy.nix b/nixos/modules/services/networking/privoxy.nix
index 8ab9a6171fc7..b8d339163425 100644
--- a/nixos/modules/services/networking/privoxy.nix
+++ b/nixos/modules/services/networking/privoxy.nix
@@ -221,6 +221,8 @@ in
 
     services.privoxy.settings = {
       user-manual = "${pkgs.privoxy}/share/doc/privoxy/user-manual";
+      # This is needed for external filters
+      temporary-directory = "/tmp";
       filterfile = [ "default.filter" ];
       actionsfile =
         [ "match-all.action"
