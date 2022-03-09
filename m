From: "Stephane Raux" <stephaneyfx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka-bin: Fix meta attributes
Date: Wed, 09 Mar 2022 06:02:18 +0000
Message-ID: <163409.patch.5eae25416199@nixpkgs.nixlore.dev>
In-Reply-To: <163409@nixpkgs.nixlore.dev>
References: <163409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163409/commits/5eae2541619909c0910086966eeb4bad9fe198d4
X-GitHub-Login: stephaneyfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Joining the entire `iosevka.meta` set seemed to cause some attributes to
not be set as expected. For example `iosevka-bin.meta.name` was
`iosevka-14.0.1` instead of `iosevka-bin-10.1.0`, and
`iosevka-bin.meta.position` also pointed to `iosevka/default.nix`
instead of `iosevka/bin.nix`.
---
 pkgs/data/fonts/iosevka/bin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
index 3ebaf49abebc..0d8f0a2eb6e7 100644
--- a/pkgs/data/fonts/iosevka/bin.nix
+++ b/pkgs/data/fonts/iosevka/bin.nix
@@ -30,7 +30,8 @@ in stdenv.mkDerivation rec {
     unzip -d $out/share/fonts/truetype $src
   '';
 
-  meta = iosevka.meta // {
+  meta = {
+    inherit (iosevka.meta) homepage downloadPage description license platforms;
     maintainers = with lib.maintainers; [
       cstrahan
     ];
