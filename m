From: "pogobanane" <38314551+pogobanane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysdig: broken with linux 6.2
Date: Tue, 28 Mar 2023 15:06:47 +0000
Message-ID: <223587.patch.ee0cdb1a196c@nixpkgs.nixlore.dev>
In-Reply-To: <223587@nixpkgs.nixlore.dev>
References: <223587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223587/commits/ee0cdb1a196cc884ac962c729b70d8c87dbfee7d
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sysdig/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index 4f5f3b585dad..a4b9ed91ee8c 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -108,7 +108,9 @@ stdenv.mkDerivation rec {
     license = with licenses; [ asl20 gpl2 mit ];
     maintainers = [maintainers.raskin];
     platforms = ["x86_64-linux"] ++ platforms.darwin;
-    broken = kernel != null && versionOlder kernel.version "4.14";
+    broken = kernel != null && (versionOlder kernel.version "4.14" ||
+      versionAtLeast kernel.version "6.2" # until sysdig is backported from nixos-unstable to a 6.2 compatible version
+    );
     homepage = "https://sysdig.com/opensource/";
     downloadPage = "https://github.com/draios/sysdig/releases";
   };
