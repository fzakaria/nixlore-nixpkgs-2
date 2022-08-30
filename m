From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] linux: 5.18.17 -> 5.18.18
Date: Tue, 30 Aug 2022 03:46:59 +0000
Message-ID: <188915.patch.bffbb6064dfe@nixpkgs.nixlore.dev>
In-Reply-To: <188915@nixpkgs.nixlore.dev>
References: <188915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188915/commits/bffbb6064dfe67a73cf80e54c4b42caed22313e3
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 636c6b3fade74cbf9fdf66f6bebcd62930a89a64)
---
 pkgs/os-specific/linux/kernel/linux-5.18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-5.18.nix b/pkgs/os-specific/linux/kernel/linux-5.18.nix
index ebba401dd671..096f197a1a1c 100644
--- a/pkgs/os-specific/linux/kernel/linux-5.18.nix
+++ b/pkgs/os-specific/linux/kernel/linux-5.18.nix
@@ -3,7 +3,7 @@
 with lib;
 
 buildLinux (args // rec {
-  version = "5.18.17";
+  version = "5.18.18";
 
   # modDirVersion needs to be x.y.z, will automatically add .0 if needed
   modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
@@ -13,6 +13,6 @@ buildLinux (args // rec {
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
-    sha256 = "0i7yms65b8kxjm92ahic0787vb9h7xblbwp1v6cq8zpns3ivv0ih";
+    sha256 = "0as0cslwz6zdiwd5wzcjggw3qpa9hzvfmxlhy72jdhn5vk47dhy1";
   };
 } // (args.argsOverride or { }))
