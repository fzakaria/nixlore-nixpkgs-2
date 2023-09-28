From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: use mkDefault in networking.useNetworkd in oci-common
Date: Thu, 28 Sep 2023 21:05:59 +0000
Message-ID: <257900.patch.e514178339da@nixpkgs.nixlore.dev>
In-Reply-To: <257900@nixpkgs.nixlore.dev>
References: <257900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257900/commits/e514178339da1b3bfb32d48c192bbc3dfffc6bd1
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make it easier to disable for those folks who don't want to use
systemd-networkd.
---
 nixos/modules/virtualisation/oci-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-common.nix b/nixos/modules/virtualisation/oci-common.nix
index ac9405e3ecfa..a620df063151 100644
--- a/nixos/modules/virtualisation/oci-common.nix
+++ b/nixos/modules/virtualisation/oci-common.nix
@@ -56,5 +56,5 @@ in
 
   # Otherwise the instance may not have a working network-online.target,
   # making the fetch-ssh-keys.service fail
-  networking.useNetworkd = true;
+  networking.useNetworkd = lib.mkDefault true;
 }
