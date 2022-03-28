From: "Jan Beinke" <git@janbeinke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/device-tree: Fix overlays unable to apply
Date: Mon, 28 Mar 2022 17:14:16 +0000
Message-ID: <166114.patch.1be57bee8d05@nixpkgs.nixlore.dev>
In-Reply-To: <166114@nixpkgs.nixlore.dev>
References: <166114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166114/commits/1be57bee8d0565a7bfd8745540fed257c8c7f523
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/device-tree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index 13c609cdf7d9..ed477f023f11 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -13,7 +13,7 @@ with lib; {
         | xargs -0 cp -v --no-preserve=mode --target-directory $out --parents
 
       for dtb in $(find $out -type f -name '*.dtb'); do
-        dtbCompat="$( fdtget -t s $dtb / compatible )"
+        dtbCompat="$( fdtget -t s $dtb / compatible || (echo INCOMPATIBLE; echo Error was caused by $dtb >&2) )"
 
         ${flip (concatMapStringsSep "\n") overlays (o: ''
         overlayCompat="$( fdtget -t s ${o.dtboFile} / compatible )"
