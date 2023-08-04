From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform: override installShellCompletion check to allow 32 bytes
Date: Fri, 04 Aug 2023 11:38:05 +0000
Message-ID: <247099.patch.32c275a517bc@nixpkgs.nixlore.dev>
In-Reply-To: <247099@nixpkgs.nixlore.dev>
References: <247099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247099/commits/32c275a517bca3e8e828322499b276bdc41977f9
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 pkgs/applications/networking/cluster/terraform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index fe653013cf4d..06aac978ed46 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -38,7 +38,7 @@ let
 
       postInstall = ''
         # https://github.com/posener/complete/blob/9a4745ac49b29530e07dc2581745a218b646b7a3/cmd/install/bash.go#L8
-        installShellCompletion --bash --name terraform <(echo complete -C terraform terraform)
+        installShellCompletion --size-check 32 --bash --name terraform <(echo complete -C terraform terraform)
       '';
 
       preCheck = ''
