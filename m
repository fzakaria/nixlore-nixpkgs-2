From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/release: disable nfs3.simple"
Date: Fri, 24 Feb 2023 09:17:40 +0000
Message-ID: <217994.patch.e2b0a61bb4ff@nixpkgs.nixlore.dev>
In-Reply-To: <217994@nixpkgs.nixlore.dev>
References: <217994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217994/commits/e2b0a61bb4ffcc2e30d211daf4699b635bebbc71
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 56828530275888e4d79ee64f8ff772bdbfe34637.
---
 nixos/release-combined.nix | 3 +--
 nixos/release-small.nix    | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index ed698b63ee63..9652be5d85b4 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -131,8 +131,7 @@ in rec {
         (onFullSupported "nixos.tests.networking.networkd.virtual")
         (onFullSupported "nixos.tests.networking.networkd.vlan")
         (onFullSupported "nixos.tests.systemd-networkd-ipv6-prefix-delegation")
-        # fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
-        #(onFullSupported "nixos.tests.nfs3.simple")
+        (onFullSupported "nixos.tests.nfs3.simple")
         (onFullSupported "nixos.tests.nfs4.simple")
         (onSystems ["x86_64-linux"] "nixos.tests.oci-containers.podman")
         (onFullSupported "nixos.tests.openssh")
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index deb428d1bec0..ae9182dc2b90 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -122,8 +122,7 @@ in rec {
         "nixos.tests.nat.firewall-conntrack"
         "nixos.tests.nat.firewall"
         "nixos.tests.nat.standalone"
-        # fails with kernel >= 5.15 https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
-        #"nixos.tests.nfs3.simple"
+        "nixos.tests.nfs3.simple"
         "nixos.tests.openssh"
         "nixos.tests.php.fpm"
         "nixos.tests.php.pcre"
