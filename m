From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] updated heredocs
Date: Fri, 11 Nov 2022 11:12:14 +0000
Message-ID: <200682.patch.2c89b1c31ad6@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/2c89b1c31ad6df146011aa5a7715f3c26967abef
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 5089710511d7..6e8d93909d5e 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -213,13 +213,24 @@ in {
       };
 
       localDomain = lib.mkOption {
-        description = lib.mdDoc "The domain serving your Mastodon instance. If webDomain is configured to host the application on a subdomain then enable pretty @username@example.com style usernames on your domain root is possible";
+        description = lib.mdDoc ''
+          The domain serving your Mastodon instance. If webDomain is configured
+          to host the application on a subdomain then enable pretty
+          @username@example.com style usernames on your domain root is possible.
+          Study https://docs.joinmastodon.org/admin/config/ before configuring
+          as this value cannot be changed once other servers federate
+          with you.
+        '';
         example = "example.org";
         type = lib.types.str;
       };
 
       webDomain = lib.mkOption {
-        description = lib.mdDoc "The web domain serving your Mastodon instance. If different to localDomain then a manual web-finger 301 redirect must be configured. See https://docs.joinmastodon.org/admin/config/";
+        description = lib.mdDoc ''
+          The web domain serving your Mastodon instance. If different to
+          localDomain then a manual web-finger 301 redirect must be
+          configured. See https://docs.joinmastodon.org/admin/config/
+        '';
         example = "social.example.org";
         type = lib.types.str;
         default = cfg.localDomain;
