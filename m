From: =?utf-8?q?F=C3=A9lix_Sanz?= <felixsanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update containers.nix to include ghcr.io in registries.search
Date: Wed, 04 Oct 2023 17:47:50 +0000
Message-ID: <259037.patch.cf4ee4236856@nixpkgs.nixlore.dev>
In-Reply-To: <259037@nixpkgs.nixlore.dev>
References: <259037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259037/commits/cf4ee4236856eee7ef905635f987479d67e4bca7
X-GitHub-Login: felixsanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub Container Registry is very common, almost on par with docker.io and quay.io. Should it be added as default value? :)
---
 nixos/modules/virtualisation/containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 3e33cabf2660..cabc7df03780 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -66,7 +66,7 @@ in
     registries = {
       search = mkOption {
         type = types.listOf types.str;
-        default = [ "docker.io" "quay.io" ];
+        default = [ "docker.io" "quay.io" "ghcr.io" ];
         description = lib.mdDoc ''
           List of repositories to search.
         '';
