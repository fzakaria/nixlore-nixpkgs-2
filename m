From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: downgrade to 11 when cross-compiling on aarch64-darwin
Date: Sat, 18 Feb 2023 23:34:55 +0000
Message-ID: <217033.patch.eaac0188f636@nixpkgs.nixlore.dev>
In-Reply-To: <217033@nixpkgs.nixlore.dev>
References: <217033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217033/commits/eaac0188f636dc46e015dbeb343e1963b2251517
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently an issue when compiling a foreign toolchain on
aarch64-darwin [0]. Until this is fixed, let's use GCC 11 in this scenario,
where it works.

[0]: https://github.com/iains/gcc-12-branch/issues/18
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a346ba031f3..adc94bd4dfdd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14367,6 +14367,8 @@ with pkgs;
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
         else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9
+        # Cross is broken with GCC 12 on aarch64-darwin: https://github.com/iains/gcc-12-branch/issues/18
+        else if (with stdenv; buildPlatform != targetPlatform && buildPlatform.isAarch64 && buildPlatform.isDarwin) then 11
         else 12;
       numS = toString num;
     in {
