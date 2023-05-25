From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixosTests.luks: mount the host Nix store
Date: Thu, 25 May 2023 17:13:22 +0000
Message-ID: <234030.patch.89952f7bb678@nixpkgs.nixlore.dev>
In-Reply-To: <234030@nixpkgs.nixlore.dev>
References: <234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234030/commits/89952f7bb678de4c51dcc8f42110fe9ad1f52260
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same rationale as in caf6f41e2e1.
---
 nixos/tests/luks.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/luks.nix b/nixos/tests/luks.nix
index c2b95c6a95fb..d5ac550a3c57 100644
--- a/nixos/tests/luks.nix
+++ b/nixos/tests/luks.nix
@@ -7,6 +7,8 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
       emptyDiskImages = [ 512 512 ];
       useBootLoader = true;
       useEFIBoot = true;
+      # To boot off the encrypted disk, we need to have a init script which comes from the Nix store
+      mountHostNixStore = true;
     };
     boot.loader.systemd-boot.enable = true;
 
