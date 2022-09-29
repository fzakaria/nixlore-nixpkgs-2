From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llvmPackages: set version 7 for armv6
Date: Thu, 29 Sep 2022 09:52:00 +0000
Message-ID: <193492.patch.348d19ad66fa@nixpkgs.nixlore.dev>
In-Reply-To: <193492@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492/commits/348d19ad66fa9dfb9c6b9a63a830fc188cac864a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In later versions the compiler-rt seems to be producing invalid code
and ultimately doesn't build on armv6.

Note: armv6 builds have been broken since bf096238.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7b781e2ba79..3ea0c1978ba6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14259,6 +14259,7 @@ with pkgs;
       /**/ if platform.isDarwin then 11
       else if platform.isFreeBSD then 7
       else if platform.isAndroid then 12
+      else if platform.system == "armv6l-linux" then 7  # This fixes armv6 cross-compilation
       else if platform.isLinux then 11
       else if platform.isWasm then 12
       else latest_version;
