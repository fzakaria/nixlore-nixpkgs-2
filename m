From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualbox: unbreak recent version as it brings Linux 5.10 support
Date: Thu, 11 Feb 2021 12:09:17 +0000
Message-ID: <112762.patch.5e56f1790726@nixpkgs.nixlore.dev>
In-Reply-To: <112762@nixpkgs.nixlore.dev>
References: <112762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112762/commits/5e56f17907262ba681754c4f527f552515cc0f16
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virtualbox/guest-additions/default.nix        | 1 -
 pkgs/os-specific/linux/virtualbox/default.nix                    | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 4678cd83759b..0118fe390f91 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -162,6 +162,5 @@ in stdenv.mkDerivation rec {
     license = "GPL";
     maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
-    broken = with kernel; kernelAtLeast "5.9";
   };
 }
diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
index 6ef2476553de..f795d36207a8 100644
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ b/pkgs/os-specific/linux/virtualbox/default.nix
@@ -18,6 +18,5 @@ stdenv.mkDerivation {
 
   meta = virtualbox.meta // {
     description = virtualbox.meta.description + " (kernel modules)";
-    broken = with kernel; kernelAtLeast "5.9";
   };
 }
