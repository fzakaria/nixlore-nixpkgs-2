From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mmctl: use correct Mattermost derivation
Date: Thu, 29 Dec 2022 02:44:53 +0000
Message-ID: <208181.patch.5a2f128e9d57@nixpkgs.nixlore.dev>
In-Reply-To: <208181@nixpkgs.nixlore.dev>
References: <208181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208181/commits/5a2f128e9d5759d969ec1c197ac348e83ebaf5a1
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have to run the full Mattermost/mmctl e2e test suite for this
derivation.
---
 pkgs/by-name/mm/mmctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmctl/package.nix b/pkgs/by-name/mm/mmctl/package.nix
index f5e6c29916f6..555f8e99f573 100644
--- a/pkgs/by-name/mm/mmctl/package.nix
+++ b/pkgs/by-name/mm/mmctl/package.nix
@@ -2,7 +2,7 @@
   mattermost,
 }:
 
-mattermost.overrideAttrs (o: {
+mattermost.withoutTests.server.overrideAttrs (o: {
   pname = "mmctl";
   subPackages = [ "cmd/mmctl" ];
 
