From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/virtualisation/linode-image: Restrict type
Date: Mon, 17 Jan 2022 22:33:42 +0000
Message-ID: <155426.patch.5400acaf56a5@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426/commits/5400acaf56a56f4656fe41325155ca7335689f95
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force diskSize to be a `ints.positive` to ensure only positive disk sizes are
entered.

Added per SuperSandro2000's request.
---
 nixos/modules/virtualisation/linode-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index 1b6df8e953f1..8c9ac2cdd5ca 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -16,7 +16,7 @@ in
 
   options = {
     virtualisation.linodeImage.diskSize = mkOption {
-      type = with types; either (enum (singleton "auto")) int;
+      type = with types; either (enum (singleton "auto")) ints.positive;
       default = "auto";
       example = 1536;
       description = ''
