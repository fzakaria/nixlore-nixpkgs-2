From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/virtualisation/linode-image: Restrict values
Date: Mon, 17 Jan 2022 22:33:46 +0000
Message-ID: <155426.patch.5c47b4c268c5@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426/commits/5c47b4c268c55b0e402664e59d780e2ba4baada5
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restrict the allowable values for the `compressionLevel` value passed to
GZIP while compressing the built image.
---
 nixos/modules/virtualisation/linode-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index d3225d50d986..cb06487b009b 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -36,7 +36,7 @@ in
     };
 
     virtualisation.linodeImage.compressionLevel = mkOption {
-      type = types.int;
+      type = types.ints.between 1 9;
       default = 6;
       description = ''
         GZIP compression level of the resulting disk image (1-9).
