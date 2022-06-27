From: "David Armstrong Lewis" <6754950+davidarmstronglewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenith: re-enable aarch64-darwin
Date: Mon, 27 Jun 2022 01:12:54 +0000
Message-ID: <179269.patch.419bf8606a21@nixpkgs.nixlore.dev>
In-Reply-To: <179269@nixpkgs.nixlore.dev>
References: <179269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179269/commits/419bf8606a21c623c5376961d3afed8a64971326
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/zenith/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
index 78091d2d4ab0..ede5bcfb9226 100644
--- a/pkgs/tools/system/zenith/default.nix
+++ b/pkgs/tools/system/zenith/default.nix
@@ -34,14 +34,11 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Sort of like top or htop but with zoom-able charts, network, and disk usage"
       + lib.optionalString nvidiaSupport ", and NVIDIA GPU usage";
     homepage = "https://github.com/bvaisvil/zenith";
     license = licenses.mit;
     maintainers = with maintainers; [ bbigras ];
-    # doesn't build on aarch64 https://github.com/bvaisvil/zenith/issues/19
-    # see https://github.com/NixOS/nixpkgs/pull/88616
-    platforms = platforms.x86;
+    platforms = platforms.all;
   };
 }
