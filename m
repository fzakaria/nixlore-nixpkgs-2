From: "Antoine Viallon" <antoine@lesviallon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-full: don't disable rav1e
Date: Wed, 05 Oct 2022 07:10:35 +0000
Message-ID: <194547.patch.ee335f7dede2@nixpkgs.nixlore.dev>
In-Reply-To: <194547@nixpkgs.nixlore.dev>
References: <194547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194547/commits/ee335f7dede27ac359c25d87b9346191bb3722a6
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cc34e2a7f4f..730df7fc0bf3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18318,7 +18318,6 @@ with pkgs;
 
   ffmpeg-full = callPackage ../development/libraries/ffmpeg-full {
     svt-av1 = if stdenv.isAarch64 then null else svt-av1;
-    rav1e = null; # We already have SVT-AV1 for faster encoding
     rtmpdump = null; # Prefer the built-in RTMP implementation
     # The following need to be fixed on Darwin
     libjack2 = if stdenv.isDarwin then null else libjack2;
