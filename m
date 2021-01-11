From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/installer: give installer VM more cores
Date: Mon, 11 Jan 2021 18:54:10 +0000
Message-ID: <109042.patch.71590db8fbe5@nixpkgs.nixlore.dev>
In-Reply-To: <109042@nixpkgs.nixlore.dev>
References: <109042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109042/commits/71590db8fbe50340f44b241a6718986d6300314f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZFS installer test runtime went from 637s to 380s on my Ryzen 3600
---
 nixos/tests/installer.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index d80cfb4bd83f..a59e088d2aee 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -284,7 +284,9 @@ let
             extraInstallerConfig
           ];
 
+          # builds stuff in the VM, needs more juice
           virtualisation.diskSize = 8 * 1024;
+          virtualisation.cores = 8;
           virtualisation.memorySize = 1536;
 
           # Use a small /dev/vdb as the root disk for the
