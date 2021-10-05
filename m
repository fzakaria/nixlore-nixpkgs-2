From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/79] nixos/containers-next: remove `|| true` from creation of `/etc/{os-release,machine-id}`
Date: Tue, 05 Oct 2021 19:47:27 +0000
Message-ID: <140669.patch.d6dded1a5e10@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/d6dded1a5e10a2118f9b3f4d0320fe6ad0bc05ec
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't fail anymore since it only gets executed on the first
boot of a container where this doesn't exist. I.e. the case where this
could fail because both files are symlinks doesn't exist anymore.
---
 nixos/modules/virtualisation/containers-next/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index 91deee7fac9a..f302834a60ae 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -435,7 +435,7 @@ in {
           preStart = mkBefore ''
             if [ ! -d /var/lib/machines/${container} ]; then
               mkdir -p /var/lib/machines/${container}/{etc,var,nix/var/nix}
-              touch /var/lib/machines/${container}/etc/{os-release,machine-id} || true
+              touch /var/lib/machines/${container}/etc/{os-release,machine-id}
             fi
           '';
 
