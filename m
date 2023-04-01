From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: use correct attribute
Date: Sat, 01 Apr 2023 18:24:52 +0000
Message-ID: <224255.patch.0491659cd060@nixpkgs.nixlore.dev>
In-Reply-To: <224255@nixpkgs.nixlore.dev>
References: <224255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224255/commits/0491659cd060c6eace115483318f53c8419f9909
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 6bbbcc58e98a..592d11d6476b 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -27,7 +27,7 @@ let
   nvidiaSettings = cfg.nvidiaSettings;
   busIDType = types.strMatching "([[:print:]]+[\:\@][0-9]{1,3}\:[0-9]{1,2}\:[0-9])?";
 
-  ibtSupport = cfg.open || (nvidia.ibtSupport or false);
+  ibtSupport = cfg.open || (nvidia_x11.ibtSupport or false);
 in
 
 {
