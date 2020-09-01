From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 5.8.1 -> 5.8.5
Date: Tue, 01 Sep 2020 22:02:51 +0000
Message-ID: <96933.patch.ba75b4220dcb@nixpkgs.nixlore.dev>
In-Reply-To: <96933@nixpkgs.nixlore.dev>
References: <96933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96933/commits/ba75b4220dcbbede9158b4be0688693c6dc6c5cd
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-zen.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
index c7d14a45068a..2ebdc4a8522b 100644
--- a/pkgs/os-specific/linux/kernel/linux-zen.nix
+++ b/pkgs/os-specific/linux/kernel/linux-zen.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, buildLinux, ... } @ args:
 
 let
-  version = "5.8.1";
+  version = "5.8.5";
 in
 
 buildLinux (args // {
@@ -12,12 +12,12 @@ buildLinux (args // {
     owner = "zen-kernel";
     repo = "zen-kernel";
     rev = "v${version}-zen1";
-    sha256 = "122q09d0sybi9lqlaxpq6ffc0ha9127bg3wzjync256lbj5394b7";
+    sha256 = "1yf4hlv6dfisdasziv41i57cn9n1w6h16ckp85kl9r25ky8cdccr";
   };
 
   extraMeta = {
     branch = "5.8/master";
-    maintainers = with stdenv.lib.maintainers; [ atemu ];
+    maintainers = with stdenv.lib.maintainers; [ atemu rvolosatovs ];
   };
 
 } // (args.argsOverride or {}))
