From: "cab" <cab404@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux.stdenv: revert gcc11 update for x86_64-linux
Date: Sun, 29 May 2022 15:42:44 +0000
Message-ID: <175319.patch.561ac04109c8@nixpkgs.nixlore.dev>
In-Reply-To: <175319@nixpkgs.nixlore.dev>
References: <175319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175319/commits/561ac04109c8830623dd6edb306efa822fe23870
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14c0f8d777da..002ca5afc826 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12532,7 +12532,8 @@ with pkgs;
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
         else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
-        else if (stdenv.targetPlatform.isx86_64 || stdenv.targetPlatform.isRiscV) then 11
+        else if (stdenv.targetPlatform.isRiscV) then 11
+        else if (stdenv.targetPlatform.isx86_64) then 10
         else if stdenv.targetPlatform.isAarch64 then 9
         else 10;
       numS = toString num;
