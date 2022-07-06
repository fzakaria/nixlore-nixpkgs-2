From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu-utils: ensure we cut off qemu dependency
Date: Wed, 06 Jul 2022 15:40:50 +0000
Message-ID: <180357.patch.3b6a5806b239@nixpkgs.nixlore.dev>
In-Reply-To: <180357@nixpkgs.nixlore.dev>
References: <180357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180357/commits/3b6a5806b239e6b5847b76fab4d0e7865a79dd45
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 312d91f14d33f08a296c744e495f61529ba77268)
---
 pkgs/applications/virtualization/qemu/utils.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/qemu/utils.nix b/pkgs/applications/virtualization/qemu/utils.nix
index f4acf9a534c9..f5998efea0e5 100644
--- a/pkgs/applications/virtualization/qemu/utils.nix
+++ b/pkgs/applications/virtualization/qemu/utils.nix
@@ -6,6 +6,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = [ qemu ];
+  disallowedRequisites = [ qemu ];
   unpackPhase = "true";
 
   installPhase = ''
