From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deluge-1_x: add removal warning
Date: Sun, 20 Dec 2020 20:01:20 +0000
Message-ID: <107281.patch.3cf819279286@nixpkgs.nixlore.dev>
In-Reply-To: <107281@nixpkgs.nixlore.dev>
References: <107281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107281/commits/3cf819279286aeea9598b14fa6f58560a10aead0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: #107280
---
 pkgs/top-level/aliases.nix      | 7 +++++++
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 22dd825b1fe8..ad110109322b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -879,4 +879,11 @@ mapAliases ({
     sddm
   ;
 
+  /* https://github.com/NixOS/nixpkgs/issues/107280 */
+  deluge-1_x = lib.trivial.warn ''
+    Deluge 1.x will be removed in NixOS 21.09. Please back up your configuration
+    directory and upgrade to Deluge 2.x. In case you are using the services.deluge module
+    this is done by setting `services.deluge.package = pkgs.deluge-2_x;`.
+    For more information visit https://github.com/NixOS/nixpkgs/issues/107280
+  '' deluge-1_x-deprecated;
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb049d9923db..53b64c8a47f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3438,7 +3438,7 @@ in
     pythonPackages = python3Packages;
     libtorrent-rasterbar = libtorrent-rasterbar-1_2_x.override { python = python3; };
   };
-  deluge-1_x = callPackage ../applications/networking/p2p/deluge/1.nix {
+  deluge-1_x-deprecated = callPackage ../applications/networking/p2p/deluge/1.nix {
     pythonPackages = python2Packages;
     libtorrent-rasterbar = libtorrent-rasterbar-1_1_x;
   };
