From: "Marcelo Zabani" <mzabani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Do generate originRequest attributes for cloudflare tunnels
Date: Wed, 07 Jun 2023 22:27:13 +0000
Message-ID: <236539.patch.28ac16e37f1b@nixpkgs.nixlore.dev>
In-Reply-To: <236539@nixpkgs.nixlore.dev>
References: <236539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236539/commits/28ac16e37f1b7f99e60b138ca2a6da342e0e1004
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflared.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index b3f0e37d8e9e..c552b76d19c8 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -284,6 +284,7 @@ in
             fullConfig = {
               tunnel = name;
               "credentials-file" = tunnel.credentialsFile;
+              originRequest = filterConfig tunnel.originRequest;
               ingress =
                 (map
                   (key: {
