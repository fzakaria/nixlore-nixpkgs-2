From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] corectrl: add additional runtime deps
Date: Wed, 22 Dec 2021 00:07:16 +0000
Message-ID: <151655.patch.fa7013ffacbd@nixpkgs.nixlore.dev>
In-Reply-To: <151655@nixpkgs.nixlore.dev>
References: <151655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151655/commits/fa7013ffacbdb4aa22fb6cc676f857523e95402a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lscpu and pidof
https://gitlab.com/corectrl/corectrl/-/wikis/Installation#optional-runtime-dependencies
---
 pkgs/applications/misc/corectrl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/corectrl/default.nix b/pkgs/applications/misc/corectrl/default.nix
index 8d12f820e8af..8ec80e995228 100644
--- a/pkgs/applications/misc/corectrl/default.nix
+++ b/pkgs/applications/misc/corectrl/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec{
 
   cmakeFlags = [ "-DWITH_PCI_IDS_PATH=${hwdata}/share/hwdata/pci.ids" ];
 
-  runtimeDeps = [ hwdata glxinfo vulkan-tools ];
+  runtimeDeps = [ hwdata glxinfo vulkan-tools util-linux procps ];
   binPath = lib.makeBinPath runtimeDeps;
 
   dontWrapQtApps = true;
