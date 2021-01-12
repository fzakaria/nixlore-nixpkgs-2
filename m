From: "Martin Potier" <martin.potier@marvid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/azure-agent: fix deprecation warning
Date: Tue, 12 Jan 2021 11:02:56 +0000
Message-ID: <109099.patch.de02ae935051@nixpkgs.nixlore.dev>
In-Reply-To: <109099@nixpkgs.nixlore.dev>
References: <109099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109099/commits/de02ae935051ffe278950b747eb7cebdba70fdde
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index 81413792eda0..41f3fa0e6642 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -146,7 +146,7 @@ in
 
     services.logrotate = {
       enable = true;
-      config = ''
+      extraConfig = ''
         /var/log/waagent.log {
             compress
             monthly
