From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] mesa: also demote anv
Date: Sat, 28 Jan 2023 13:24:47 +0000
Message-ID: <213158.patch.b071fdb268fd@nixpkgs.nixlore.dev>
In-Reply-To: <213158@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158/commits/b071fdb268fdad2ea424f5914d895f3896c20b84
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index c8968c5250f8..a3b48ffa745c 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -37,7 +37,6 @@
   if stdenv.isLinux then
     [
       "amd" # AMD (aka RADV)
-      "intel" # Intel (aka ANV)
       "microsoft-experimental" # WSL virtualized GPU (aka DZN/Dozen)
       "swrast" # software renderer (aka Lavapipe)
       "virtio-experimental" # QEMU virtualized GPU (aka VirGL)
@@ -49,6 +48,7 @@
       "panfrost" # ARM Mali Midgard and up (T/G series)
     ]
     ++ lib.optionals stdenv.isx86_64 [
+      "intel" # Intel (aka ANV), could work on non-x86_64 with PCIe cards, but doesn't build as of 22.3.4
       "intel_hasvk" # Intel Haswell/Broadwell, experimental, x86_64 only
     ]
   else [ "auto" ]
