From: "Marcelo Zabani" <mzabani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Clarify privileges of credentials file
Date: Wed, 07 Jun 2023 22:27:14 +0000
Message-ID: <236539.patch.89d095f8c297@nixpkgs.nixlore.dev>
In-Reply-To: <236539@nixpkgs.nixlore.dev>
References: <236539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236539/commits/89d095f8c29775575b6dc52c8b90f0a9a237609c
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should perhaps be obvious, but it bit me. The extra words
probably won't hurt.
---
 nixos/modules/services/networking/cloudflared.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index c552b76d19c8..841e48b2b755 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -170,7 +170,7 @@ in
           credentialsFile = mkOption {
             type = types.str;
             description = lib.mdDoc ''
-              Credential file.
+              Credential file. The account that runs cloudflared needs to have access to this file.
 
               See [https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/tunnel-useful-terms/#credentials-file](Credentials file).
             '';
