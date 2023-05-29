From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: 12 -> 13
Date: Mon, 29 May 2023 19:40:15 +0000
Message-ID: <234858.patch.8798bfca0afa@nixpkgs.nixlore.dev>
In-Reply-To: <234858@nixpkgs.nixlore.dev>
References: <234858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234858/commits/8798bfca0afaa904ed0e170aeb577e0bc6cff05b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch default gcc from 12 branch to 13 branch. Typical expected
breakages are listed in https://gcc.gnu.org/gcc-13/porting_to.html

The simplest ones are missing includes due to header dependency changes.
More interesting are added assters for `rebind` allocator. We'll need
a hydra run for that.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dcf46a01bb4..5d9f03b62587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15222,7 +15222,7 @@ with pkgs;
   inherit (let
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
-        else 12;
+        else 13;
       numS = toString num;
     in {
       gcc = pkgs.${"gcc${numS}"};
